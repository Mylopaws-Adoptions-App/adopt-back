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

--
-- Data for Name: marketplace_product; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (11, 'SUV upto 20 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 20 KM package to travel anywhere from your pickup location up to 20 KM. If you want to travel above 20 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 500.00, 1, 1, '338d19f9-e49d-4ea1-9e2e-8be53e304279', true, 'productsList/9_2PZNbvp.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (4, 'Hatchback upto 15 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 15 KM package to travel anywhere from your pickup location up to 15 KM. If you want to travel above 15 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 500.00, 1, 1, '8587b195-0108-43f7-b4f8-439e0c32d231', true, 'productsList/2_jRzH5S2.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (3, 'Hatchback upto 10 km', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 10 KM package to travel anywhere from your pickup location up to 10 KM. If you want to travel above 10 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 250.00, 1, 1, '98664f2d-b0a3-4502-bf66-9fba38bc7e11', true, 'productsList/1_mcPkUrq.png', false, 2, 2, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (5, 'Hatchback upto 20 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 20 KM package to travel anywhere from your pickup location up to 20 KM. If you want to travel above 20 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 500.00, 1, 1, 'acc7872b-e46e-443f-b7fb-bffb5ca9ddae', true, 'productsList/3_r8BfwA5.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (6, 'Hatchback upto 25 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 25 KM package to travel anywhere from your pickup location up to 25 KM. If you want to travel above 25 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 500.00, 1, 1, '7824a762-cae7-4e6a-9dc8-0ed72e75e7f0', true, 'productsList/4_Ofu5Ej7.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (7, 'Hatchback upto 30 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 30 KM package to travel anywhere from your pickup location up to 30 KM. If you want to travel above 30 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 500.00, 1, 1, '425ea56b-228f-4503-98fd-426b86f01c8a', true, 'productsList/5.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (8, 'Hatchback above 30 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this package to travel anywhere from your pickup location above 30 KM.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 750.00, 1, 1, 'a7f8a730-a47e-4373-8d86-7685281ed8e1', true, 'productsList/6_XpoUiZU.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (9, 'SUV upto 10 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 10 KM package to travel anywhere from your pickup location up to 10 KM. If you want to travel above 10 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 300.00, 1, 1, 'e11703e3-cace-41e3-847b-556bf4be3c5c', true, 'productsList/7_Cn7mbfU.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (10, 'SUV upto 15 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 10 KM package to travel anywhere from your pickup location up to 10 KM. If you want to travel above 10 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 300.00, 1, 1, '5cac4f67-3f58-4815-ba7b-9ab555936842', true, 'productsList/8_M304M6Y.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (12, 'SUV upto 25 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 25 KM package to travel anywhere from your pickup location up to 25 KM. If you want to travel above 25 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 500.00, 1, 1, '4412e20c-4f46-4ea2-aa1d-3ca476006bf6', true, 'productsList/10_GTOekNA.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (1, 'test', 'test cat', 1.00, 1, 1, 'a51bdc67-afe9-493e-b15c-db0c19a481ce', true, 'productsList/Screenshot_2023-10-25_053851.png', true, 1, 1, 329, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (13, 'SUV upto 30 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 30 KM package to travel anywhere from your pickup location up to 30 KM. If you want to travel above 30 KM, please book a bigger package.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 750.00, 1, 1, '6e913c08-195d-453e-b521-dc6ce105155e', true, 'productsList/11_MWU1gqv.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (14, 'SUV above 30 KM', 'Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.

Book this 30 KM package to travel anywhere from your pickup location for a travel distance for more than 30 KM.

Once you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.

Happy riding!', 750.00, 1, 1, '8cf7df49-b5eb-4a48-9715-54558adcdd31', true, 'productsList/12_hwQpPqH.png', false, 2, 9, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (15, 'Complete Air Travel', 'We know the extreme hassle for doing an airline travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.

We will get you the documents, the pee pads, the crate, the vaccination & fit to fly certificates - Everything! Trust us & be prepared to fly comfortably with your pet.

Book with a nominal amount now to get a call from our team!', 100.00, 1, 1, 'daaed9ac-6e75-445a-9aa8-bd03c1aafca3', true, 'productsList/Hatchback.png', false, 2, 11, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (16, 'Handler & Helper', 'We know the extreme hassle for doing an airline travel with your pet. Its not easy and you need a handler & helper who can manage your pet for the entire journey. We have a crew of absolutely amazing animal lovers who can be a great companion for you & your pet on any air travel. 

Book with a nominal amount now to get a call from our team and we will assign a handler/helper for your travel.', 500.00, 1, 1, '28fd867e-31e0-4818-87c7-ad24fce79d93', true, 'productsList/14_AxkR08a.png', false, 2, 11, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (17, 'Cage (on Rent)', 'We know the extreme hassle for doing an airline travel with your pet. One of the biggest requirements is a cage which is approved by airlines. We bring a host of options for airline approved cages which you can rent for a per trip charge of Rs 1,000.

There will be a security deposit of 5,000 that will be kept with us and we will refund the rest of the amount back to you once you hand over the cage back to us.

If there is any material damage to the cage such that it is no longer fit for another travel, we will be forfeiting your deposit made to us.

Rent now to avail the cage', 1000.00, 1, 1, 'c9359840-7359-41bc-9ff4-b111f16813fc', true, 'productsList/15.png', false, 2, 11, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (18, 'Handler & Helper', 'We know the extreme hassle for doing an train travel with your pet. Its not easy and you need a handler & helper who can manage your pet for the entire journey. We have a crew of absolutely amazing animal lovers who can be a great companion for you & your pet on any train travel. 

Book with a nominal amount now to get a call from our team and we will assign a handler/helper for your travel.', 500.00, 1, 1, '33864e23-0eb7-4f04-bd32-e36bfb5cf6e1', true, 'productsList/14_bt2G2jG.png', false, 2, 12, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (19, 'Complete Train Travel', 'We know the extreme hassle for doing a train travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.

We will get you the documents, the pickup from your home to the train station, a helper, the train tickets & orange pass- Everything! 

Trust us & be prepared to fly comfortably with your pet. Book with a nominal amount now to get a call from our team!', 500.00, 1, 1, '4018a0bf-505f-4c44-b20b-ac721148f5cf', true, 'productsList/Hatchback_7K4YZU0.png', false, 2, 12, 330, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (2, 'Time4Tuna', 'Purr! Purr! Purr! Its Time4Tuna.

Did you know that Tuna is also a great source of omega-3 essential fatty acids EPA and DHA, which can contribute to overall skin and coat health and may also help improve inflammatory conditions for your furball. Mylopaws TimeTuna is carefully processed to maintain its natural freshness and flavor along with no added colors and preservatives. Grab Time4Tuna now!', 117.00, 1, 85, '3369780a-a3f4-4f91-bdf1-b7d3c5c8963d', false, 'productsList/WhatsApp_Image_2023-11-17_at_12.06.02_e9eae7a5.jpg', true, 2, 6, 330, 2);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (24, 'Platinum Homestay - Medium Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:

1. Diet: <To be input>
2. Exercise: <To be input>
3. Checks: <To be input>
4. Aggression Levels acceptable: <To be input>

The per day charges for the boarding will be Rs 900 per day for a medium paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 900.00, 1, 20, '8057d990-3510-468d-baf2-8bccd103dd28', true, 'productsList/21.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (26, 'Resortstay - Small Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the resortstay of your furball in this gold package:

1. Diet: <To be input>
2. Exercise: <To be input>
3. Checks: <To be input>
4. Aggression Levels acceptable: <To be input>

The per day charges for the boarding will be Rs 800 per day for a small paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 800.00, 1, 10, '3d129a36-e127-40bd-bbd1-7a2418b859cd', true, 'productsList/23_HL1kti7.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (21, 'Gold Homestay - Medium Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:

1. Diet: Personalised diet based on the daily food habit of your pawsome friend.
2. Exercise: Leash free run in the morning and evening. And 2 times normal walk based on the walk timing of the baby.
3. Checks: Parent inspections allowed with 2 hour prior intimation.
4. Aggression Levels acceptable: Friendly to mild aggressive paws are welcome.

The per day charges for the boarding will be Rs 750 per day for a medium paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 750.00, 1, 25, '228d81a0-2b0e-42ed-b998-ad114151b211', true, 'productsList/18.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (28, 'Resortstay - Large Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the resortstay of your furball in this gold package:

1. Diet: <To be input>
2. Exercise: <To be input>
3. Checks: <To be input>
4. Aggression Levels acceptable: <To be input>

The per day charges for the boarding will be Rs 900 per day for a large paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 900.00, 1, 30, '61e0bbf2-fc47-49c3-9369-4793e98757f8', true, 'productsList/25_B24pR7v.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (23, 'Platinum Homestay - Small Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:

1. Diet: <To be input>
2. Exercise: <To be input>
3. Checks: <To be input>
4. Aggression Levels acceptable: <To be input>

The per day charges for the boarding will be Rs 750 per day for a small paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 750.00, 1, 10, 'cb27bfb3-ef48-4511-9614-1dde671c0443', true, 'productsList/20.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (20, 'Gold Homestay - Small Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:

1. Diet: Personalised diet based on the daily food habit of your pawsome friend.
2. Exercise: Leash free run in the morning and evening. And 2 times normal walk based on the walk timing of the baby.
3. Checks: Parent inspections allowed with 2 hour prior intimation.
4. Aggression Levels acceptable: Friendly to mild aggressive paws are welcome.

The per day charges for the boarding will be Rs 650 per day for a small paw (5-10 Kgs) and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payable for the boarding.

Happy Pawparenting!', 650.00, 1, 10, '01cd9241-cd21-4600-bfcc-8769589210f6', true, 'productsList/17.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (22, 'Gold Homestay - Large Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:

1. Diet: Personalised diet based on the daily food habit of your pawsome friend.
2. Exercise: Leash free run in the morning and evening. And 2 times normal walk based on the walk timing of the baby.
3. Checks: Parent inspections allowed with 2 hour prior intimation.
4. Aggression Levels acceptable: Friendly to mild aggressive paws are welcome.

The per day charges for the boarding will be Rs 850 per day for a small paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 850.00, 1, 30, '10aadfa3-0887-4965-8c1d-e3fdf145827d', true, 'productsList/19.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (27, 'Resortstay - Medium Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the resortstay of your furball in this gold package:

1. Diet: <To be input>
2. Exercise: <To be input>
3. Checks: <To be input>
4. Aggression Levels acceptable: <To be input>

The per day charges for the boarding will be Rs 850 per day for a medium paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 850.00, 1, 20, 'f5a414c6-1406-4e50-94f9-d7e4d736a807', true, 'productsList/24_wi8W8LD.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (25, 'Platinum Homestay - Large Paw', 'Hello Pet Parent!

We, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:

1. Diet: <To be input>
2. Exercise: <To be input>
3. Checks: <To be input>
4. Aggression Levels acceptable: <To be input>

The per day charges for the boarding will be Rs 1000 per day for a large paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.

Happy Pawparenting!', 1000.00, 1, 30, '752130b5-6e43-481b-8885-447f167c9851', true, 'productsList/22.png', false, 2, 14, 330, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (29, 'Chicken Meal', 'This food has un-fussed many fussy eaters. No filler carbs are like soy, wheat, corn are used, hence dogs become leaner, active and their coat shines. Dogs love to eat daily, and parents find poop to reduce half in size and smell. All our products are specially vacuum packaged to retain the taste, freshness, and nutrition!

This is a physical pouch 250gm*4 = 1kg.

Note:- All foods need refrigeration since we do not add any preservatives. But you can serve it hot or cold, depends on your dog''s preference.', 350.00, 1, 1, '1c62e32a-75b5-4d75-b974-ba1cb42e2672', false, 'productsList/chicken__ingredients.JPG', false, 12, 19, 347, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (31, 'Bonver', 'Pawsome meal for all kind of breads most lovable food for your furries.

Total of 4 packs * 250g = 1 KG

Main ingredients: Human grade Bone less Chicken, Liver, Eggs, Red rice, Turmeric our special Nutri Mix.', 490.00, 1, 1, '423c933c-586e-4237-874d-bba1356dda23', false, 'productsList/new_liver_recipe.jpg', false, 12, 19, 347, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (30, 'Amazing multiprotein Combo', 'Here is a combo if your highness wants a taste of all! Try out the combo pack of all our 8 different recipes each pack containing 250gm of PawtBelly LITE, Veggie-Free, Chicken Meal, Chunks Meal, Grain Free Meal, Gizzardoats Meal, Fish Meal, Lamb Meal.

Total of 8 packs * 250g = 2KG

Storage: -
-> Once you receive the package immediately need to be refrigerated below 4° Celsius since we do not add any Chemicals or Preservatives.
-> But you can serve it hot or cold, depends on your dog''s preference.
-> Pouches are not microwave - safe, please don''t use directly in oven.
-> Once pouches is opened its should be served immediately if any leftover then refrigerate un-used meal and use within 12 hours.
-> Don''t use if the pouch is puffed/blotted or leaking.', 1001.00, 1, 2, '71c29085-58b5-49d2-ac15-ff56869007a3', false, 'productsList/multi_protein_trail.jpg', false, 12, 19, 347, 1);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (32, 'Bangalore to Outstation', 'Introducing our premium 7-seater pet transportation service – the ultimate solution for pet owners who prioritize comfort, safety, and convenience for their furry companions. Our spacious vehicles ensure that your pets travel in style while enjoying a stress-free journey.

Key Features:

Ample Seating Space: Our 7-seater pet vehicles boast generous seating arrangements, allowing your pets to move around comfortably during the journey and ensuring they have sufficient space to sit, lie down, and explore.

Secure Restraints: Safety is our top priority. Our vehicles are equipped with harnesses and seat belts, ensuring that your pets remain secure and protected throughout the entire ride. These restraints are designed to accommodate pets of various sizes, providing peace of mind for pet owners.

Climate Control: Our vehicles are equipped with advanced climate control systems to maintain a comfortable temperature for your pets, regardless of external weather conditions. This feature is crucial to ensure your pets stay cool and relaxed, especially during hot summer months or chilly winter days.

Large Viewing Windows: Pets love to observe the world around them, and our 7-seater vehicles feature large, pet-friendly windows that allow them to enjoy the scenery during the journey. These windows are designed to provide optimal visibility and natural light, contributing to a positive and enjoyable travel experience for your pets.

Professional and Caring Staff: Our dedicated and trained staff members are passionate about providing the best possible experience for your pets. They understand the unique needs of animals during transportation and are committed to ensuring a stress-free and enjoyable journey for every furry passenger.

Customizable Amenities: We understand that every pet is unique, and our service is customizable to cater to individual preferences. Whether your pet prefers a cozy blanket, a favorite toy, or specific treats, our team is ready to accommodate special requests to make the journey as personalized and pleasant as possible.

Embark on a journey with peace of mind, knowing that your pets are in capable hands with our 6-seater pet transportation service. Experience the difference of traveling with a service that prioritizes the well-being, comfort, and happiness of your beloved pets.', 25.00, 1, 1, '2404d665-0832-4cfc-a4d2-a155f4f1158c', false, 'productsList/962f7f4b-96a5-4eee-8575-518e8723cd4e.jpg', false, 2, 10, 355, 3);
INSERT INTO public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) VALUES (33, 'Training Manual', 'Do you want to have a pet but are scared and confused since you don''t know if you will be able to handle a pet with your current lifestyle? 

If yes, you have the right book in your hands. Pawprints of Love is a 30-day journey that we go on with you and your pawchild, holding your hand at every step of the way to create a strong and tight bond with your new furry family member. All you have to do is wake up every day, follow this book, and at the end of this journey, we assure you that you will find yourself in a space with your paw family filled with abundant love and happiness, with efficient skills to seamlessly manage and nurture your pet. Let''s make your paw family together!

Give us a chance, and you will find your life filled with pure love and joy.', 500.00, 1, 0, '70fd2a0d-f8aa-4a7a-9d37-8f515e3e63ed', true, 'productsList/pawprints_flat_lay-100-min.jpg', false, 2, 18, 330, 3);


--
-- Name: marketplace_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_product_id_seq', 33, true);


--
-- PostgreSQL database dump complete
--

