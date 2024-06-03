pg_dump: warning: there are circular foreign-key constraints on this table:
pg_dump:   marketplace_category
pg_dump: You might not be able to restore the dump without using --disable-triggers or temporarily dropping the constraints.
pg_dump: Consider using a full dump instead of a --data-only dump to avoid this problem.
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
-- Data for Name: marketplace_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (2, 'Travel', 'Now travel seamlessly with your furball. Book your ride on Mylopaws & get ready for a fun ride!', 'category/1_HG6O0s3.png', NULL);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (1, 'Cat Experiences', 'Click on this to shop anything & everything for your cat, from grooming to discounted litters, from boarding to furniture, from fashion to vaccinations. We will take care of all your cat''s experiences.', 'category/11_IhSSDvu.png', NULL);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (4, 'Cat Litter', 'Is getting monthly litter supply becoming tedious and expensive? Do you want to save big and get it delivered to your doorstep with ease? Then, think no more. Try a hassle free shopping for your feline furball.', 'category/2008.i126.003.cat_growth_stages-04.jpg', 1);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (5, 'Home Grooming', 'Book a hassle-free and comfortable grooming session for your feline friend with Mylopaws.', 'category/3_z75fpq8.png', 1);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (6, 'Cat Food', 'Shop anything & everything related to your feline furball''s diet! At Mylopaws, find a comprehensive & curated set of options to make your cat''s meal healthy, nutritious & full of love', 'category/4_f9kH6VS.png', NULL);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (9, 'Intracity - BLR', 'Now travel anywhere and everywhere within Bangalore with our cab partners. We have an amazing set of animal loving cab partners who will be the perfect riding companions for your furball. You can ride with your furball or have your furball travel safely with us alone.

We promise extreme love & care for your paw & hence, we will ensure that your paw travels in the cabs exactly like a human travels.

Happy Riding!', 'category/6.png', 2);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (10, 'Outstation - BLR', 'Now travel anywhere and everywhere across India from Bangalore with Mylopaws. We have an amazing set of animal loving cab partners who will be the perfect riding companions for your furball. We understand that a long trip involves and requires a lot of care & we are ready to provide that to you & your furball. After completing 150+ outstations in just 5 months of our operations, we have the experience to handle your long journey. So, plan with us!

We promise extreme love & care for your paw & hence, we will ensure that your paw travels in the cabs exactly like a human travels.

Happy Riding!', 'category/9_LZxOY4E.png', 2);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (11, 'Air Travel', 'We know the extreme hassle for doing an airline travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.

We will get you the documents, the pee pads, the crate, the vaccination & fit to fly certificates - Everything! Trust us & be prepared to fly comfortably with your pet.

Book with a nominal amount now to get a call from our team!', 'category/Air_travel.jpg', 2);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (12, 'Train Travel', 'We know the extreme hassle for doing a train travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.

We will get you the documents, the pickup from your home to the train station, a helper, the train tickets & orange pass- Everything! 

Trust us & be prepared to fly comfortably with your pet. Book with a nominal amount now to get a call from our team!', 'category/pet-in-train-16622267833x2.jpg', 2);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (3, 'Dog Boarding', 'Click here to shop anything & everything for your furball. Be it from boarding to grooming, fashion to toys, leashes to vaccinations. We will fill everything that your furball experiences with love & care. Give us a try !', 'category/2_ctTQv9Y.png', NULL);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (19, 'Fresh Food', 'Now, treat your sweet little furball with a dose of fresh food every day with our most curated & crafted brands bringing you the best quality with love & care. Shop on Mylopaws now to get started on a fun filled and happy journey with your furball.', 'category/download.jpeg', 8);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (13, 'Koramangala', 'We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws', 'category/5.png', 3);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (7, 'Whitefield', 'We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws', 'category/2_daNLHQE.png', 3);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (14, 'Sarjapur', 'We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws', 'category/1_OEA2Dij.png', 3);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (15, 'Hobli', 'We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws', 'category/4_U8IBcH2.png', 3);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (16, 'Hormavu', 'We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws', 'category/6_I3vOVwZ.png', 3);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (17, 'Dog Experiences', 'Explore a wide range of products and services for your beloved pet by clicking here. Whether it''s boarding, grooming, fashion, toys, leashes, or vaccinations, we''ve got everything to ensure your furball''s experiences are filled with love and care. Give us a chance to cater to your pet''s needs!', 'category/dog-2848295_1280.jpg', NULL);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (8, 'Dog Food', 'A dog''s diet is an art, not a science. We, at Mylopaws know that and hence, we bring you a curated set of options lined up to make your furball''s diet balanced & full of love.', 'category/dog-food-5168940_1280.jpg', NULL);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (20, 'Treats', 'Dog treats are snacks designed for dogs, commonly used in training or as rewards. It''s crucial to choose treats that match a dog''s nutritional needs, and moderation is key to preventing overfeeding. Consulting with a vet ensures the treats are suitable for the dog''s health. We at Mylopaws make sure that your furball gets the best quality of treats.', 'category/dog-treats-6870910_1280.jpg', 8);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (23, 'Baked', 'Pup cakes are dog-friendly cupcakes made with safe ingredients like dog-friendly flour, fruits, and vegetables. Popular for celebrating dogs'' special occasions, these treats are a creative and indulgent alternative to traditional cakes.', 'category/pexels-sam-lion-5732443.jpg', 8);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (22, 'Supplements', 'Supplements for dogs provide various benefits, including support for joint, skin, and coat health, digestive well-being, immune system strength, weight management, cognitive function, allergy relief, dental health, and overall vitality.', 'category/pexels-ready-made-3850790.jpg', 8);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (21, 'Dehydrated Treats', 'Dehydrated dog treats are beneficial due to nutrient retention, concentrated natural flavors, and suitability for dogs with sensitivities. Their chewy texture promotes dental health, and they offer convenience with a longer shelf life. Ideal for training, these treats often have single, identifiable ingredients, ensuring simplicity and moderation in feeding. Consulting with a veterinarian is recommended for proper integration into a dog''s diet.', 'category/beef-6565724_1280.jpg', 8);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (24, 'Dry Food', 'Now complete your furball''s diet with a healthy & wholesome list of dry foods', 'category/dog-food-5168940_1280_fMCFI5c.jpg', 8);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (25, 'Pharmacy', 'Now buy your OTC medicines with the click of a button', 'category/Pharmacy.jpg', 17);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (26, 'Artwork', 'Now interact with an array of artists for a fun filled time with your furball', 'category/StockSnap_KDFVIYEYB2.jpg', 17);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (27, 'Artwork', 'Now interact with amazing artists to have a fun filled & memorable moments with your furball', 'category/StockSnap_KDFVIYEYB2_UshoV79.jpg', 1);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (28, 'Toys & Accessories', 'Browse & find cool & innovative solutions for your furball. We will keep bringing great mind stimulating & utility focussed products that will make your furball''s life easy, fun & engaging', 'category/mathew-coulton-ZnHEa8mHOxw-unsplash_1.jpg', 17);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (29, 'Toys & Accessories', 'Browse & find cool & innovative solutions for your furball. We will keep bringing great mind stimulating & utility focussed products that will make your furball''s life easy, fun & engaging', 'category/manja-vitolic-PKb5MU9ROe8-unsplash_1.jpg', 1);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (18, 'New Paws', 'Do you want to have a pet but are scared and confused since you don''t know if you will be able to handle a pet with your current lifestyle? If yes, you have the right book in your hands. Pawprints of Love is a 30-day journey that we go on with you and your pawchild, holding your hand at every step of the way to create a strong and tight bond with your new furry
family member. All you have to do is wake up every day, follow this book, and at the end of this journey, we assure you that you will find yourself in a space with your paw family filled with abundant love and happiness, with efficient skills to seamlessly manage and nurture your pet. Let''s make your paw family together!', 'category/pawprints_flat_lay_5_1.png', 17);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (30, 'Grooming', 'Now buy new products being launched to keep your furball grooming the best !', 'category/j-balla-photography-F57xLufncj8-unsplash.jpg', 17);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (31, 'Grooming', 'Now buy new products being launched to keep your feline furball grooming the best !', 'category/reba-spike-PEQIIwnIGdo-unsplash.jpg', 1);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (32, 'Cleanup', 'We know that a clean home is a safe home for your pet and we are bringing the best solutions for you to keep it spotless.', 'category/towfiqu-barbhuiya-ho-p7qLBewk-unsplash_1.jpg', 17);
INSERT INTO public.marketplace_category (id, name, description, category_img, parent_id) VALUES (33, 'Cleanup', 'We know that a clean home is a safe home for your pet and we are bringing the best solutions for you to keep it spotless.', 'category/towfiqu-barbhuiya-ho-p7qLBewk-unsplash_1_LAxvwq7.jpg', 1);


--
-- Name: marketplace_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_category_id_seq', 33, true);


--
-- PostgreSQL database dump complete
--

