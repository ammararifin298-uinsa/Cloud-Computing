-- LacakIn Consolidated Master and Seed Data

--
-- PostgreSQL database dump
--



-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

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
-- Data for Name: shipment_statuses; Type: TABLE DATA; Schema: public; Owner: -
--

SET SESSION AUTHORIZATION DEFAULT;

ALTER TABLE public.shipment_statuses DISABLE TRIGGER ALL;

COPY public.shipment_statuses (code, label, sort_order, is_terminal) FROM stdin;
DIPICKUP	Sudah Dipickup Kurir	2	f
BOOKED	Menunggu Pickup Kurir	1	f
DITERIMA	Diterima di Gerai	3	f
DISIMPAN	Disimpan di Gudang	4	f
DALAM_PERJALANAN	Dalam Perjalanan	5	f
DIKIRIM	Dikirim Kurir	6	f
GAGAL_KIRIM	Gagal Kirim	7	f
RETUR	Retur ke Pengirim	8	t
BATAL	Dibatalkan	9	t
SELESAI	Selesai Diterima	10	t
\.


ALTER TABLE public.shipment_statuses ENABLE TRIGGER ALL;

--
-- Data for Name: allowed_transitions; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.allowed_transitions DISABLE TRIGGER ALL;

COPY public.allowed_transitions (from_status, to_status, allowed_roles, requires_proof) FROM stdin;
BOOKED	DITERIMA	{operator,admin,superadmin}	f
BOOKED	BATAL	{operator,admin,superadmin}	f
DITERIMA	DISIMPAN	{operator,admin,superadmin}	f
DITERIMA	DALAM_PERJALANAN	{operator,kurir,admin,superadmin}	f
DITERIMA	BATAL	{admin,superadmin}	f
DISIMPAN	DALAM_PERJALANAN	{operator,kurir,admin,superadmin}	f
DISIMPAN	DIKIRIM	{operator,kurir,admin,superadmin}	f
DALAM_PERJALANAN	DISIMPAN	{operator,admin,superadmin}	f
DALAM_PERJALANAN	DIKIRIM	{operator,kurir,admin,superadmin}	f
DIKIRIM	SELESAI	{kurir,operator,admin,superadmin}	t
DIKIRIM	GAGAL_KIRIM	{kurir,operator,admin,superadmin}	t
GAGAL_KIRIM	DIKIRIM	{kurir,operator,admin,superadmin}	f
GAGAL_KIRIM	DISIMPAN	{operator,admin,superadmin}	f
GAGAL_KIRIM	RETUR	{operator,admin,superadmin}	t
BOOKED	DIPICKUP	{kurir,operator,admin,superadmin}	f
DIPICKUP	DITERIMA	{kurir,operator,admin,superadmin}	f
DIPICKUP	DISIMPAN	{operator,admin,superadmin}	f
DIPICKUP	DIKIRIM	{kurir,operator,admin,superadmin}	f
DITERIMA	DIKIRIM	{operator,kurir,admin,superadmin}	f
\.


ALTER TABLE public.allowed_transitions ENABLE TRIGGER ALL;

--
-- Data for Name: provinces; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.provinces DISABLE TRIGGER ALL;

COPY public.provinces (id, code, name) FROM stdin;
1	35	Jawa Timur
\.


ALTER TABLE public.provinces ENABLE TRIGGER ALL;

--
-- Data for Name: zones; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.zones DISABLE TRIGGER ALL;

COPY public.zones (id, code, name, description) FROM stdin;
1	Z1	Surabaya Raya	Surabaya, Sidoarjo, Gresik
2	Z2	Ring Terdekat	Mojokerto, Pasuruan, Jombang, Lamongan, Bangkalan
3	Z3	Malang Raya dan Tapal Kuda Barat	Malang, Batu, Probolinggo, Lumajang
4	Z4	Mataraman dan Pantura Barat	Kediri, Blitar, Madiun, Ponorogo, Pacitan, Bojonegoro, Tuban, dll
5	Z5	Tapal Kuda Timur dan Madura	Jember, Banyuwangi, Bondowoso, Situbondo, Sampang, Pamekasan, Sumenep
\.


ALTER TABLE public.zones ENABLE TRIGGER ALL;

--
-- Data for Name: cities; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.cities DISABLE TRIGGER ALL;

COPY public.cities (id, province_id, zone_id, code, name, type) FROM stdin;
1	1	4	35.01	Pacitan	KABUPATEN
2	1	4	35.02	Ponorogo	KABUPATEN
3	1	4	35.03	Trenggalek	KABUPATEN
4	1	4	35.04	Tulungagung	KABUPATEN
5	1	4	35.05	Blitar	KABUPATEN
6	1	4	35.06	Kediri	KABUPATEN
7	1	3	35.07	Malang	KABUPATEN
8	1	3	35.08	Lumajang	KABUPATEN
9	1	5	35.09	Jember	KABUPATEN
10	1	5	35.10	Banyuwangi	KABUPATEN
11	1	5	35.11	Bondowoso	KABUPATEN
12	1	5	35.12	Situbondo	KABUPATEN
13	1	3	35.13	Probolinggo	KABUPATEN
14	1	2	35.14	Pasuruan	KABUPATEN
15	1	1	35.15	Sidoarjo	KABUPATEN
16	1	2	35.16	Mojokerto	KABUPATEN
17	1	2	35.17	Jombang	KABUPATEN
18	1	4	35.18	Nganjuk	KABUPATEN
19	1	4	35.19	Madiun	KABUPATEN
20	1	4	35.20	Magetan	KABUPATEN
21	1	4	35.21	Ngawi	KABUPATEN
22	1	4	35.22	Bojonegoro	KABUPATEN
23	1	4	35.23	Tuban	KABUPATEN
24	1	2	35.24	Lamongan	KABUPATEN
25	1	1	35.25	Gresik	KABUPATEN
26	1	2	35.26	Bangkalan	KABUPATEN
27	1	5	35.27	Sampang	KABUPATEN
28	1	5	35.28	Pamekasan	KABUPATEN
29	1	5	35.29	Sumenep	KABUPATEN
30	1	4	35.71	Kediri	KOTA
31	1	4	35.72	Blitar	KOTA
32	1	3	35.73	Malang	KOTA
33	1	3	35.74	Probolinggo	KOTA
34	1	2	35.75	Pasuruan	KOTA
35	1	2	35.76	Mojokerto	KOTA
36	1	4	35.77	Madiun	KOTA
37	1	1	35.78	Surabaya	KOTA
38	1	3	35.79	Batu	KOTA
\.


ALTER TABLE public.cities ENABLE TRIGGER ALL;

--
-- Data for Name: districts; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.districts DISABLE TRIGGER ALL;

COPY public.districts (id, city_id, code, name) FROM stdin;
1	1	35.01.01	Donorojo
2	1	35.01.02	Pringkuku
3	1	35.01.03	Punung
4	1	35.01.04	Pacitan
5	1	35.01.05	Kebonagung
6	1	35.01.06	Arjosari
7	1	35.01.07	Nawangan
8	1	35.01.08	Bandar
9	1	35.01.09	Tegalombo
10	1	35.01.10	Tulakan
11	1	35.01.11	Ngadirojo
12	1	35.01.12	Sudimoro
13	2	35.02.01	Slahung
14	2	35.02.02	Ngrayun
15	2	35.02.03	Bungkal
16	2	35.02.04	Sambit
17	2	35.02.05	Sawoo
18	2	35.02.06	Sooko
19	2	35.02.07	Pulung
20	2	35.02.08	Mlarak
21	2	35.02.09	Jetis
22	2	35.02.10	Siman
23	2	35.02.11	Balong
24	2	35.02.12	Kauman
25	2	35.02.13	Badegan
26	2	35.02.14	Sampung
27	2	35.02.15	Sukorejo
28	2	35.02.16	Babadan
29	2	35.02.17	Ponorogo
30	2	35.02.18	Jenangan
31	2	35.02.19	Ngebel
32	2	35.02.20	Jambon
33	2	35.02.21	Pudak
34	3	35.03.01	Panggul
35	3	35.03.02	Munjungan
36	3	35.03.03	Pule
37	3	35.03.04	Dongko
38	3	35.03.05	Tugu
39	3	35.03.06	Karangan
40	3	35.03.07	Kampak
41	3	35.03.08	Watulimo
42	3	35.03.09	Bendungan
43	3	35.03.10	Gandusari
44	3	35.03.11	Trenggalek
45	3	35.03.12	Pogalan
46	3	35.03.13	Durenan
47	3	35.03.14	Suruh
48	4	35.04.01	Tulungagung
49	4	35.04.02	Boyolangu
50	4	35.04.03	Kedungwaru
51	4	35.04.04	Ngantru
52	4	35.04.05	Kauman
53	4	35.04.06	Pagerwojo
54	4	35.04.07	Sendang
55	4	35.04.08	Karangrejo
56	4	35.04.09	Gondang
57	4	35.04.10	Sumbergempol
58	4	35.04.11	Ngunut
59	4	35.04.12	Pucanglaban
60	4	35.04.13	Rejotangan
61	4	35.04.14	Kalidawir
62	4	35.04.15	Besuki
63	4	35.04.16	Campurdarat
64	4	35.04.17	Bandung
65	4	35.04.18	Pakel
66	4	35.04.19	Tanggunggunung
67	5	35.05.01	Wonodadi
68	5	35.05.02	Udanawu
69	5	35.05.03	Srengat
70	5	35.05.04	Kademangan
71	5	35.05.05	Bakung
72	5	35.05.06	Ponggok
73	5	35.05.07	Sanankulon
74	5	35.05.08	Wonotirto
75	5	35.05.09	Nglegok
76	5	35.05.10	Kanigoro
77	5	35.05.11	Garum
78	5	35.05.12	Sutojayan
79	5	35.05.13	Panggungrejo
80	5	35.05.14	Talun
81	5	35.05.15	Gandusari
82	5	35.05.16	Binangun
83	5	35.05.17	Wlingi
84	5	35.05.18	Doko
85	5	35.05.19	Kesamben
86	5	35.05.20	Wates
87	5	35.05.21	Selorejo
88	5	35.05.22	Selopuro
89	6	35.06.01	Semen
90	6	35.06.02	Mojo
91	6	35.06.03	Kras
92	6	35.06.04	Ngadiluwih
93	6	35.06.05	Kandat
94	6	35.06.06	Wates
95	6	35.06.07	Ngancar
96	6	35.06.08	Puncu
97	6	35.06.09	Plosoklaten
98	6	35.06.10	Gurah
99	6	35.06.11	Pagu
100	6	35.06.12	Gampengrejo
101	6	35.06.13	Grogol
102	6	35.06.14	Papar
103	6	35.06.15	Purwoasri
104	6	35.06.16	Plemahan
105	6	35.06.17	Pare
106	6	35.06.18	Kepung
107	6	35.06.19	Kandangan
108	6	35.06.20	Tarokan
109	6	35.06.21	Kunjang
110	6	35.06.22	Banyakan
111	6	35.06.23	Ringinrejo
112	6	35.06.24	Kayen Kidul
113	6	35.06.25	Ngasem
114	6	35.06.26	Badas
115	7	35.07.01	Donomulyo
116	7	35.07.02	Pagak
117	7	35.07.03	Bantur
118	7	35.07.04	Sumbermanjing Wetan
119	7	35.07.05	Dampit
120	7	35.07.06	Ampelgading
121	7	35.07.07	Poncokusumo
122	7	35.07.08	Wajak
123	7	35.07.09	Turen
124	7	35.07.10	Gondanglegi
125	7	35.07.11	Kalipare
126	7	35.07.12	Sumberpucung
127	7	35.07.13	Kepanjen
128	7	35.07.14	Bululawang
129	7	35.07.15	Tajinan
130	7	35.07.16	Tumpang
131	7	35.07.17	Jabung
132	7	35.07.18	Pakis
133	7	35.07.19	Pakisaji
134	7	35.07.20	Ngajum
135	7	35.07.21	Wagir
136	7	35.07.22	Dau
137	7	35.07.23	Karangploso
138	7	35.07.24	Singosari
139	7	35.07.25	Lawang
140	7	35.07.26	Pujon
141	7	35.07.27	Ngantang
142	7	35.07.28	Kasembon
143	7	35.07.29	Gedangan
144	7	35.07.30	Tirtoyudo
145	7	35.07.31	Kromengan
146	7	35.07.32	Wonosari
147	7	35.07.33	Pagelaran
148	8	35.08.01	Tempursari
149	8	35.08.02	Pronojiwo
150	8	35.08.03	Candipuro
151	8	35.08.04	Pasirian
152	8	35.08.05	Tempeh
153	8	35.08.06	Kunir
154	8	35.08.07	Yosowilangun
155	8	35.08.08	Rowokangkung
156	8	35.08.09	Tekung
157	8	35.08.10	Lumajang
158	8	35.08.11	Pasrujambe
159	8	35.08.12	Senduro
160	8	35.08.13	Gucialit
161	8	35.08.14	Padang
162	8	35.08.15	Sukodono
163	8	35.08.16	Kedungjajang
164	8	35.08.17	Jatiroto
165	8	35.08.18	Randuagung
166	8	35.08.19	Klakah
167	8	35.08.20	Ranuyoso
168	8	35.08.21	Sumbersuko
169	9	35.09.01	Jombang
170	9	35.09.02	Kencong
171	9	35.09.03	Sumberbaru
172	9	35.09.04	Gumukmas
173	9	35.09.05	Umbulsari
174	9	35.09.06	Tanggul
175	9	35.09.07	Semboro
176	9	35.09.08	Puger
177	9	35.09.09	Bangsalsari
178	9	35.09.10	Balung
179	9	35.09.11	Wuluhan
180	9	35.09.12	Ambulu
181	9	35.09.13	Rambipuji
182	9	35.09.14	Panti
183	9	35.09.15	Sukorambi
184	9	35.09.16	Jenggawah
185	9	35.09.17	Ajung
186	9	35.09.18	Tempurejo
187	9	35.09.19	Kaliwates
188	9	35.09.20	Patrang
189	9	35.09.21	Sumbersari
190	9	35.09.22	Arjasa
191	9	35.09.23	Mumbulsari
192	9	35.09.24	Pakusari
193	9	35.09.25	Jelbuk
194	9	35.09.26	Mayang
195	9	35.09.27	Kalisat
196	9	35.09.28	Ledokombo
197	9	35.09.29	Sukowono
198	9	35.09.30	Silo
199	9	35.09.31	Sumberjambe
200	10	35.10.01	Pesanggaran
201	10	35.10.02	Bangorejo
202	10	35.10.03	Purwoharjo
203	10	35.10.04	Tegaldlimo
204	10	35.10.05	Muncar
205	10	35.10.06	Cluring
206	10	35.10.07	Gambiran
207	10	35.10.08	Srono
208	10	35.10.09	Genteng
209	10	35.10.10	Glenmore
210	10	35.10.11	Kalibaru
211	10	35.10.12	Singojuruh
212	10	35.10.13	Rogojampi
213	10	35.10.14	Kabat
214	10	35.10.15	Glagah
215	10	35.10.16	Banyuwangi
216	10	35.10.17	Giri
217	10	35.10.18	Wongsorejo
218	10	35.10.19	Songgon
219	10	35.10.20	Sempu
220	10	35.10.21	Kalipuro
221	10	35.10.22	Siliragung
222	10	35.10.23	Tegalsari
223	10	35.10.24	Licin
224	10	35.10.25	Blimbingsari
225	11	35.11.01	Maesan
226	11	35.11.02	Tamanan
227	11	35.11.03	Tlogosari
228	11	35.11.04	Sukosari
229	11	35.11.05	Pujer
230	11	35.11.06	Grujugan
231	11	35.11.07	Curahdami
232	11	35.11.08	Tenggarang
233	11	35.11.09	Wonosari
234	11	35.11.10	Tapen
235	11	35.11.11	Bondowoso
236	11	35.11.12	Wringin
237	11	35.11.13	Tegalampel
238	11	35.11.14	Klabang
239	11	35.11.15	Cermee
240	11	35.11.16	Prajekan
241	11	35.11.17	Pakem
242	11	35.11.18	Sumberwringin
243	11	35.11.19	Sempol
244	11	35.11.20	Binakal
245	11	35.11.21	Taman Krocok
246	11	35.11.22	Botolinggo
247	11	35.11.23	Jambesari Darus Sholah
248	12	35.12.01	Jatibanteng
249	12	35.12.02	Besuki
250	12	35.12.03	Suboh
251	12	35.12.04	Mlandingan
252	12	35.12.05	Kendit
253	12	35.12.06	Panarukan
254	12	35.12.07	Situbondo
255	12	35.12.08	Panji
256	12	35.12.09	Mangaran
257	12	35.12.10	Kapongan
258	12	35.12.11	Arjasa
259	12	35.12.12	Jangkar
260	12	35.12.13	Asembagus
261	12	35.12.14	Banyuputih
262	12	35.12.15	Sumbermalang
263	12	35.12.16	Banyuglugur
264	12	35.12.17	Bungatan
265	13	35.13.01	Sukapura
266	13	35.13.02	Sumber
267	13	35.13.03	Kuripan
268	13	35.13.04	Bantaran
269	13	35.13.05	Leces
270	13	35.13.06	Banyuanyar
271	13	35.13.07	Tiris
272	13	35.13.08	Krucil
273	13	35.13.09	Gading
274	13	35.13.10	Pakuniran
275	13	35.13.11	Kotaanyar
276	13	35.13.12	Paiton
277	13	35.13.13	Besuk
278	13	35.13.14	Kraksaan
279	13	35.13.15	Krejengan
280	13	35.13.16	Pajarakan
281	13	35.13.17	Maron
282	13	35.13.18	Gending
283	13	35.13.19	Dringu
284	13	35.13.20	Tegalsiwalan
285	13	35.13.21	Sumberasih
286	13	35.13.22	Wonomerto
287	13	35.13.23	Tongas
288	13	35.13.24	Lumbang
289	14	35.14.01	Purwodadi
290	14	35.14.02	Tutur
291	14	35.14.03	Puspo
292	14	35.14.04	Lumbang
293	14	35.14.05	Pasrepan
294	14	35.14.06	Kejayan
295	14	35.14.07	Wonorejo
296	14	35.14.08	Purwosari
297	14	35.14.09	Sukorejo
298	14	35.14.10	Prigen
299	14	35.14.11	Pandaan
300	14	35.14.12	Gempol
301	14	35.14.13	Beji
302	14	35.14.14	Bangil
303	14	35.14.15	Rembang
304	14	35.14.16	Kraton
305	14	35.14.17	Pohjentrek
306	14	35.14.18	Gondangwetan
307	14	35.14.19	Winongan
308	14	35.14.20	Grati
309	14	35.14.21	Nguling
310	14	35.14.22	Lekok
311	14	35.14.23	Rejoso
312	14	35.14.24	Tosari
313	15	35.15.01	Tarik
314	15	35.15.02	Prambon
315	15	35.15.03	Krembung
316	15	35.15.04	Porong
317	15	35.15.05	Jabon
318	15	35.15.06	Tanggulangin
319	15	35.15.07	Candi
320	15	35.15.08	Sidoarjo
321	15	35.15.09	Tulangan
322	15	35.15.10	Wonoayu
323	15	35.15.11	Krian
324	15	35.15.12	Balongbendo
325	15	35.15.13	Taman
326	15	35.15.14	Sukodono
327	15	35.15.15	Buduran
328	15	35.15.16	Gedangan
329	15	35.15.17	Sedati
330	15	35.15.18	Waru
331	16	35.16.01	Jatirejo
332	16	35.16.02	Gondang
333	16	35.16.03	Pacet
334	16	35.16.04	Trawas
335	16	35.16.05	Ngoro
336	16	35.16.06	Pungging
337	16	35.16.07	Kutorejo
338	16	35.16.08	Mojosari
339	16	35.16.09	Dlanggu
340	16	35.16.10	Bangsal
341	16	35.16.11	Puri
342	16	35.16.12	Trowulan
343	16	35.16.13	Sooko
344	16	35.16.14	Gedeg
345	16	35.16.15	Kemlagi
346	16	35.16.16	Jetis
347	16	35.16.17	Dawarblandong
348	16	35.16.18	Mojoanyar
349	17	35.17.01	Perak
350	17	35.17.02	Gudo
351	17	35.17.03	Ngoro
352	17	35.17.04	Bareng
353	17	35.17.05	Wonosalam
354	17	35.17.06	Mojoagung
355	17	35.17.07	Mojowarno
356	17	35.17.08	Diwek
357	17	35.17.09	Jombang
358	17	35.17.10	Peterongan
359	17	35.17.11	Sumobito
360	17	35.17.12	Kesamben
361	17	35.17.13	Tembelang
362	17	35.17.14	Ploso
363	17	35.17.15	Plandaan
364	17	35.17.16	Kabuh
365	17	35.17.17	Kudu
366	17	35.17.18	Bandarkedungmulyo
367	17	35.17.19	Jogoroto
368	17	35.17.20	Megaluh
369	17	35.17.21	Ngusikan
370	18	35.18.01	Sawahan
371	18	35.18.02	Ngetos
372	18	35.18.03	Berbek
373	18	35.18.04	Loceret
374	18	35.18.05	Pace
375	18	35.18.06	Prambon
376	18	35.18.07	Ngronggot
377	18	35.18.08	Kertosono
378	18	35.18.09	Patianrowo
379	18	35.18.10	Baron
380	18	35.18.11	Tanjunganom
381	18	35.18.12	Sukomoro
382	18	35.18.13	Nganjuk
383	18	35.18.14	Bagor
384	18	35.18.15	Wilangan
385	18	35.18.16	Rejoso
386	18	35.18.17	Gondang
387	18	35.18.18	Ngluyu
388	18	35.18.19	Lengkong
389	18	35.18.20	Jatikalen
390	19	35.19.01	Kebonsari
391	19	35.19.02	Dolopo
392	19	35.19.03	Geger
393	19	35.19.04	Dagangan
394	19	35.19.05	Kare
395	19	35.19.06	Gemarang
396	19	35.19.07	Wungu
397	19	35.19.08	Madiun
398	19	35.19.09	Jiwan
399	19	35.19.10	Balerejo
400	19	35.19.11	Mejayan
401	19	35.19.12	Saradan
402	19	35.19.13	Pilangkenceng
403	19	35.19.14	Sawahan
404	19	35.19.15	Wonoasri
405	20	35.20.01	Poncol
406	20	35.20.02	Parang
407	20	35.20.03	Lembeyan
408	20	35.20.04	Takeran
409	20	35.20.05	Kawedanan
410	20	35.20.06	Magetan
411	20	35.20.07	Plaosan
412	20	35.20.08	Panekan
413	20	35.20.09	Sukomoro
414	20	35.20.10	Bendo
415	20	35.20.11	Maospati
416	20	35.20.12	Barat
417	20	35.20.13	Karangrejo
418	20	35.20.14	Karas
419	20	35.20.15	Kartoharjo
420	20	35.20.16	Ngariboyo
421	20	35.20.17	Nguntoronadi
422	20	35.20.18	Sidorejo
423	21	35.21.01	Sine
424	21	35.21.02	Ngrambe
425	21	35.21.03	Jogorogo
426	21	35.21.04	Kendal
427	21	35.21.05	Geneng
428	21	35.21.06	Kwadungan
429	21	35.21.07	Karangjati
430	21	35.21.08	Padas
431	21	35.21.09	Ngawi
432	21	35.21.10	Paron
433	21	35.21.11	Kedunggalar
434	21	35.21.12	Widodaren
435	21	35.21.13	Mantingan
436	21	35.21.14	Pangkur
437	21	35.21.15	Bringin
438	21	35.21.16	Pitu
439	21	35.21.17	Karanganyar
440	21	35.21.18	Gerih
441	21	35.21.19	Kasreman
442	22	35.22.01	Ngraho
443	22	35.22.02	Tambakrejo
444	22	35.22.03	Ngambon
445	22	35.22.04	Ngasem
446	22	35.22.05	Bubulan
447	22	35.22.06	Dander
448	22	35.22.07	Sugihwaras
449	22	35.22.08	Kedungadem
450	22	35.22.09	Kepohbaru
451	22	35.22.10	Baureno
452	22	35.22.11	Kanor
453	22	35.22.12	Sumberrejo
454	22	35.22.13	Balen
455	22	35.22.14	Kapas
456	22	35.22.15	Bojonegoro
457	22	35.22.16	Kalitidu
458	22	35.22.17	Malo
459	22	35.22.18	Purwosari
460	22	35.22.19	Padangan
461	22	35.22.20	Kasiman
462	22	35.22.21	Temayang
463	22	35.22.22	Margomulyo
464	22	35.22.23	Trucuk
465	22	35.22.24	Sukosewu
466	22	35.22.25	Kedewan
467	22	35.22.26	Gondang
468	22	35.22.27	Sekar
469	22	35.22.28	Gayam
470	23	35.23.01	Kenduruan
471	23	35.23.02	Jatirogo
472	23	35.23.03	Bangilan
473	23	35.23.04	Bancar
474	23	35.23.05	Senori
475	23	35.23.06	Tambakboyo
476	23	35.23.07	Singgahan
477	23	35.23.08	Kerek
478	23	35.23.09	Parengan
479	23	35.23.10	Montong
480	23	35.23.11	Soko
481	23	35.23.12	Jenu
482	23	35.23.13	Merakurak
483	23	35.23.14	Rengel
484	23	35.23.15	Semanding
485	23	35.23.16	Tuban
486	23	35.23.17	Plumpang
487	23	35.23.18	Palang
488	23	35.23.19	Widang
489	23	35.23.20	Grabagan
490	24	35.24.01	Sukorame
491	24	35.24.02	Bluluk
492	24	35.24.03	Modo
493	24	35.24.04	Ngimbang
494	24	35.24.05	Babat
495	24	35.24.06	Kedungpring
496	24	35.24.07	Brondong
497	24	35.24.08	Laren
498	24	35.24.09	Sekaran
499	24	35.24.10	Maduran
500	24	35.24.11	Sambeng
501	24	35.24.12	Sugio
502	24	35.24.13	Pucuk
503	24	35.24.14	Paciran
504	24	35.24.15	Solokuro
505	24	35.24.16	Mantup
506	24	35.24.17	Sukodadi
507	24	35.24.18	Karanggeneng
508	24	35.24.19	Kembangbahu
509	24	35.24.20	Kalitengah
510	24	35.24.21	Turi
511	24	35.24.22	Lamongan
512	24	35.24.23	Tikung
513	24	35.24.24	Karangbinangun
514	24	35.24.25	Deket
515	24	35.24.26	Glagah
516	24	35.24.27	Sarirejo
517	25	35.25.01	Dukun
518	25	35.25.02	Balongpanggang
519	25	35.25.03	Panceng
520	25	35.25.04	Benjeng
521	25	35.25.05	Duduksampeyan
522	25	35.25.06	Wringinanom
523	25	35.25.07	Ujungpangkah
524	25	35.25.08	Kedamean
525	25	35.25.09	Sidayu
526	25	35.25.10	Manyar
527	25	35.25.11	Cerme
528	25	35.25.12	Bungah
529	25	35.25.13	Menganti
530	25	35.25.14	Kebomas
531	25	35.25.15	Driyorejo
532	25	35.25.16	Gresik
533	25	35.25.17	Sangkapura
534	25	35.25.18	Tambak
535	26	35.26.01	Bangkalan
536	26	35.26.02	Socah
537	26	35.26.03	Burneh
538	26	35.26.04	Kamal
539	26	35.26.05	Arosbaya
540	26	35.26.06	Geger
541	26	35.26.07	Klampis
542	26	35.26.08	Sepulu
543	26	35.26.09	Tanjung Bumi
544	26	35.26.10	Kokop
545	26	35.26.11	Kwanyar
546	26	35.26.12	Labang
547	26	35.26.13	Tanah Merah
548	26	35.26.14	Tragah
549	26	35.26.15	Blega
550	26	35.26.16	Modung
551	26	35.26.17	Konang
552	26	35.26.18	Galis
553	27	35.27.01	Sreseh
554	27	35.27.02	Torjun
555	27	35.27.03	Sampang
556	27	35.27.04	Camplong
557	27	35.27.05	Omben
558	27	35.27.06	Kedungdung
559	27	35.27.07	Jrengik
560	27	35.27.08	Tambelangan
561	27	35.27.09	Banyuates
562	27	35.27.10	Robatal
563	27	35.27.11	Sokobanah
564	27	35.27.12	Ketapang
565	27	35.27.13	Pangarengan
566	27	35.27.14	Karangpenang
567	28	35.28.01	Tlanakan
568	28	35.28.02	Pademawu
569	28	35.28.03	Galis
570	28	35.28.04	Pamekasan
571	28	35.28.05	Proppo
572	28	35.28.06	Palengaan
573	28	35.28.07	Pegantenan
574	28	35.28.08	Larangan
575	28	35.28.09	Pakong
576	28	35.28.10	Waru
577	28	35.28.11	Batumarmar
578	28	35.28.12	Kadur
579	28	35.28.13	Pasean
580	29	35.29.01	Kota Sumenep
581	29	35.29.02	Kalianget
582	29	35.29.03	Manding
583	29	35.29.04	Talango
584	29	35.29.05	Bluto
585	29	35.29.06	Saronggi
586	29	35.29.07	Lenteng
587	29	35.29.08	Giliginting
588	29	35.29.09	Guluk-Guluk
589	29	35.29.10	Ganding
590	29	35.29.11	Pragaan
591	29	35.29.12	Ambunten
592	29	35.29.13	Pasongsongan
593	29	35.29.14	Dasuk
594	29	35.29.15	Rubaru
595	29	35.29.16	Batang Batang
596	29	35.29.17	Batuputih
597	29	35.29.18	Dungkek
598	29	35.29.19	Gapura
599	29	35.29.20	Gayam
600	29	35.29.21	Nonggunong
601	29	35.29.22	Ra'as
602	29	35.29.23	Masalembu
603	29	35.29.24	Arjasa
604	29	35.29.25	Sapeken
605	29	35.29.26	Batuan
606	29	35.29.27	Kangayan
607	30	35.71.01	Mojoroto
608	30	35.71.02	Kota
609	30	35.71.03	Pesantren
610	31	35.72.01	Kepanjenkidul
611	31	35.72.02	Sukorejo
612	31	35.72.03	Sananwetan
613	32	35.73.01	Blimbing
614	32	35.73.02	Klojen
615	32	35.73.03	Kedungkandang
616	32	35.73.04	Sukun
617	32	35.73.05	Lowokwaru
618	33	35.74.01	Kademangan
619	33	35.74.02	Wonoasih
620	33	35.74.03	Mayangan
621	33	35.74.04	Kanigaran
622	33	35.74.05	Kedopok
623	34	35.75.01	Gadingrejo
624	34	35.75.02	Purworejo
625	34	35.75.03	Bugul Kidul
626	34	35.75.04	Panggungrejo
627	35	35.76.01	Prajuritkulon
628	35	35.76.02	Magersari
629	35	35.76.03	Kranggan
630	36	35.77.01	Kartoharjo
631	36	35.77.02	Manguharjo
632	36	35.77.03	Taman
633	37	35.78.01	Karang Pilang
634	37	35.78.02	Wonocolo
635	37	35.78.03	Rungkut
636	37	35.78.04	Wonokromo
637	37	35.78.05	Tegalsari
638	37	35.78.06	Sawahan
639	37	35.78.07	Genteng
640	37	35.78.08	Gubeng
641	37	35.78.09	Sukolilo
642	37	35.78.10	Tambaksari
643	37	35.78.11	Simokerto
644	37	35.78.12	Pabean Cantian
645	37	35.78.13	Bubutan
646	37	35.78.14	Tandes
647	37	35.78.15	Krembangan
648	37	35.78.16	Semampir
649	37	35.78.17	Kenjeran
650	37	35.78.18	Lakarsantri
651	37	35.78.19	Benowo
652	37	35.78.20	Wiyung
653	37	35.78.21	Dukuh Pakis
654	37	35.78.22	Gayungan
655	37	35.78.23	Jambangan
656	37	35.78.24	Tenggilis Mejoyo
657	37	35.78.25	Gunung Anyar
658	37	35.78.26	Mulyorejo
659	37	35.78.27	Sukomanunggal
660	37	35.78.28	Asem Rowo
661	37	35.78.29	Bulak
662	37	35.78.30	Pakal
663	37	35.78.31	Sambikerep
664	38	35.79.01	Batu
665	38	35.79.02	Bumiaji
666	38	35.79.03	Junrejo
\.


ALTER TABLE public.districts ENABLE TRIGGER ALL;

--
-- Data for Name: hubs; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.hubs DISABLE TRIGGER ALL;

COPY public.hubs (id, code, name, kind, city_id, is_active) FROM stdin;
1	MLG-HR01	Hub Regional Singosari, Malang	HUB_REGIONAL	7	t
2	JBR-LK01	Loket Jember Kota	LOKET	9	t
3	JBR-HR01	Hub Regional Jember	HUB_REGIONAL	9	t
4	BWI-LK01	Loket Banyuwangi Kota	LOKET	10	t
5	BWI-KG01	Terminal Kargo Pelabuhan Ketapang	TERMINAL_KARGO	10	t
6	BWI-HR01	Hub Regional Banyuwangi	HUB_REGIONAL	10	t
7	PSR-TR01	Hub Transit Pandaan	HUB_TRANSIT	14	t
8	SDA-LM01	Hub Kurir Sidoarjo	LASTMILE	15	t
9	SDA-LK01	Loket Sidoarjo Kota	LOKET	15	t
10	SUB-KG01	Terminal Kargo Juanda (SUB)	TERMINAL_KARGO	15	t
11	MJK-TR01	Hub Cross-Dock Mojokerto	HUB_TRANSIT	16	t
12	JBG-LK01	Loket Jombang Kota	LOKET	17	t
13	BJN-HR01	Hub Regional Bojonegoro	HUB_REGIONAL	22	t
14	GSK-LK01	Loket Gresik Kota	LOKET	25	t
15	GSK-TR01	Hub Industri Gresik	HUB_TRANSIT	25	t
16	PMK-LK01	Loket Pamekasan Kota	LOKET	28	t
17	PMK-HR01	Hub Regional Madura, Pamekasan	HUB_REGIONAL	28	t
18	KDR-LK01	Loket Kediri Kota	LOKET	30	t
19	KDR-HR01	Hub Regional Kediri	HUB_REGIONAL	30	t
20	MLG-LM01	Hub Kurir Malang Kota	LASTMILE	32	t
21	MLG-LK01	Loket Lowokwaru, Malang	LOKET	32	t
22	PBL-TR01	Hub Transit Probolinggo	HUB_TRANSIT	33	t
23	MJK-LK01	Loket Mojokerto Kota	LOKET	35	t
24	MAD-LK01	Loket Madiun Kota	LOKET	36	t
25	MAD-HR01	Hub Regional Madiun	HUB_REGIONAL	36	t
26	SUB-LM02	Hub Kurir Surabaya Utara	LASTMILE	37	t
27	SUB-LM01	Hub Kurir Surabaya Selatan	LASTMILE	37	t
28	SUB-LK03	Loket Tandes, Surabaya	LOKET	37	t
29	SUB-LK02	Loket Wonokromo, Surabaya	LOKET	37	t
30	SUB-LK01	Loket Gubeng, Surabaya	LOKET	37	t
31	SUB-KG02	Terminal Kargo Tanjung Perak	TERMINAL_KARGO	37	t
32	SUB-DC01	DC Rungkut, Surabaya	GUDANG_UTAMA	37	t
34	PCT-LK01	Loket Pacitan Kota	LOKET	1	t
35	PNG-LK01	Loket Ponorogo Kota	LOKET	2	t
36	TRG-LK01	Loket Trenggalek Kota	LOKET	3	t
37	TLG-LK01	Loket Tulungagung Kota	LOKET	4	t
38	BLT-LK02	Loket Kanigoro, Kab. Blitar	LOKET	5	t
39	KDR-LK02	Loket Pare, Kab. Kediri	LOKET	6	t
40	LMJ-LK01	Loket Lumajang Kota	LOKET	8	t
41	BDW-LK01	Loket Bondowoso Kota	LOKET	11	t
42	STB-LK01	Loket Situbondo Kota	LOKET	12	t
43	PBL-LK01	Loket Kraksaan, Kab. Probolinggo	LOKET	13	t
44	NGJ-LK01	Loket Nganjuk Kota	LOKET	18	t
45	MAD-LK02	Loket Caruban, Kab. Madiun	LOKET	19	t
46	MGT-LK01	Loket Magetan Kota	LOKET	20	t
47	NGW-LK01	Loket Ngawi Kota	LOKET	21	t
48	TBN-LK01	Loket Tuban Kota	LOKET	23	t
49	LMG-LK01	Loket Lamongan Kota	LOKET	24	t
50	BKL-LK01	Loket Bangkalan Kota	LOKET	26	t
51	SPG-LK01	Loket Sampang Kota	LOKET	27	t
52	SMN-LK01	Loket Sumenep Kota	LOKET	29	t
53	BLT-LK01	Loket Blitar Kota	LOKET	31	t
54	PSR-LK01	Loket Pasuruan Kota	LOKET	34	t
55	BTU-LK01	Loket Batu Kota	LOKET	38	t
\.


ALTER TABLE public.hubs ENABLE TRIGGER ALL;

--
-- Data for Name: vehicle_models; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.vehicle_models DISABLE TRIGGER ALL;

COPY public.vehicle_models (id, vehicle_type, brand, model, min_year, is_active) FROM stdin;
1	Sepeda Motor	Honda	Beat	2016	t
2	Sepeda Motor	Honda	Vario 125	2016	t
3	Sepeda Motor	Honda	Vario 160	2021	t
4	Sepeda Motor	Honda	Scoopy	2016	t
5	Sepeda Motor	Honda	Supra X 125	2016	t
6	Sepeda Motor	Honda	Revo Fit	2016	t
7	Sepeda Motor	Honda	PCX 160	2020	t
8	Sepeda Motor	Honda	ADV 160	2021	t
9	Sepeda Motor	Yamaha	NMAX	2016	t
10	Sepeda Motor	Yamaha	Aerox 155	2017	t
11	Sepeda Motor	Yamaha	Mio M3	2016	t
12	Sepeda Motor	Yamaha	Gear 125	2020	t
13	Sepeda Motor	Yamaha	Lexi	2018	t
14	Sepeda Motor	Yamaha	Jupiter Z1	2016	t
15	Sepeda Motor	Yamaha	Vega Force	2016	t
16	Sepeda Motor	Suzuki	Nex II	2018	t
17	Sepeda Motor	Suzuki	Address	2016	t
18	Mobil Van / Blind Van	Daihatsu	Gran Max Blind Van	2015	t
19	Mobil Van / Blind Van	Suzuki	APV Blind Van	2015	t
20	Mobil Van / Blind Van	Suzuki	Carry Blind Van	2018	t
21	Mobil Van / Blind Van	Wuling	Formo Blind Van	2019	t
22	Mobil Van / Blind Van	DFSK	Gelora Blind Van	2020	t
23	Pick Up / Box	Daihatsu	Gran Max Pick Up	2015	t
24	Pick Up / Box	Daihatsu	Gran Max Box	2015	t
25	Pick Up / Box	Suzuki	New Carry Pick Up	2018	t
26	Pick Up / Box	Suzuki	New Carry Box	2018	t
27	Pick Up / Box	Mitsubishi	L300 Pick Up	2015	t
28	Pick Up / Box	Mitsubishi	L300 Box	2015	t
29	Pick Up / Box	Isuzu	Traga Pick Up	2018	t
30	Pick Up / Box	Isuzu	Traga Box	2018	t
31	Pick Up / Box	Wuling	Formo Max Pick Up	2022	t
\.


ALTER TABLE public.vehicle_models ENABLE TRIGGER ALL;

--
-- Data for Name: villages; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.villages DISABLE TRIGGER ALL;

COPY public.villages (id, district_id, code, name, type, postal_code) FROM stdin;
1	1	35.01.01.2001	Widoro	DESA	63554
2	1	35.01.01.2002	Sawahan	DESA	63554
3	1	35.01.01.2003	Kalak	DESA	63554
4	1	35.01.01.2004	Sendang	DESA	63554
5	1	35.01.01.2005	Klepu	DESA	63554
6	1	35.01.01.2006	Gedompol	DESA	63554
7	1	35.01.01.2007	Cemeng	DESA	63554
8	1	35.01.01.2008	Gendaran	DESA	63554
9	1	35.01.01.2009	Sukodono	DESA	63554
10	1	35.01.01.2010	Sekar	DESA	63554
11	1	35.01.01.2011	Donorojo	DESA	63554
12	1	35.01.01.2012	Belah	DESA	63554
13	2	35.01.02.2001	Dersono	DESA	63552
14	2	35.01.02.2002	Sugihwaras	DESA	63552
15	2	35.01.02.2003	Watukarung	DESA	63552
16	2	35.01.02.2004	Jlubang	DESA	63552
17	2	35.01.02.2005	Candi	DESA	63552
18	2	35.01.02.2006	Poko	DESA	63552
19	2	35.01.02.2007	Dadapan	DESA	63552
20	2	35.01.02.2008	Pringkuku	DESA	63552
21	2	35.01.02.2009	Sobo	DESA	63552
22	2	35.01.02.2010	Ngadirejan	DESA	63552
23	2	35.01.02.2011	Glinggangan	DESA	63552
24	2	35.01.02.2012	Pelem	DESA	63552
25	2	35.01.02.2013	Tamanasri	DESA	63552
26	3	35.01.03.2001	Bomo	DESA	63553
27	3	35.01.03.2002	Sooka	DESA	63553
28	3	35.01.03.2003	Punung	DESA	63553
29	3	35.01.03.2004	Mendolo Kidul	DESA	63553
30	3	35.01.03.2005	Piton	DESA	63553
31	3	35.01.03.2006	Kendal	DESA	63553
32	3	35.01.03.2007	Wareng	DESA	63553
33	3	35.01.03.2008	Mantren	DESA	63553
34	3	35.01.03.2009	Mendolo Lor	DESA	63553
35	3	35.01.03.2010	Ploso	DESA	63553
36	3	35.01.03.2011	Gondosari	DESA	63553
37	3	35.01.03.2012	Kebonsari	DESA	63553
38	3	35.01.03.2013	Tinatar	DESA	63553
39	4	35.01.04.1001	Sidoharjo	KELURAHAN	63514
40	4	35.01.04.1002	Ploso	KELURAHAN	63515
41	4	35.01.04.1008	Baleharjo	KELURAHAN	63511
42	4	35.01.04.1012	Pucangsewu	KELURAHAN	63513
43	4	35.01.04.1013	Pacitan	KELURAHAN	63512
44	4	35.01.04.2003	Kembang	DESA	63518
45	4	35.01.04.2004	Sukoharjo	DESA	63518
46	4	35.01.04.2005	Kayen	DESA	63518
47	4	35.01.04.2006	Sirnoboyo	DESA	63518
48	4	35.01.04.2007	Arjowinangun	DESA	63516
49	4	35.01.04.2009	Bangunsari	DESA	63518
50	4	35.01.04.2010	Sedeng	DESA	63518
51	4	35.01.04.2011	Sumberharjo	DESA	63518
52	4	35.01.04.2014	Tanjungsari	DESA	63518
53	4	35.01.04.2015	Menadi	DESA	63517
54	4	35.01.04.2016	Mentoro	DESA	63518
55	4	35.01.04.2017	Purworejo	DESA	63518
56	4	35.01.04.2018	Nanggungan	DESA	63518
57	4	35.01.04.2019	Widoro	DESA	63518
58	4	35.01.04.2020	Semanten	DESA	63518
59	4	35.01.04.2021	Sambong	DESA	63518
60	4	35.01.04.2022	Banjarsari	DESA	63518
61	4	35.01.04.2023	Bolosingo	DESA	63518
62	4	35.01.04.2024	Ponggok	DESA	63518
63	4	35.01.04.2025	Tambakrejo	DESA	63518
64	5	35.01.05.2001	Plumbungan	DESA	63561
65	5	35.01.05.2002	Karangnongko	DESA	63561
66	5	35.01.05.2003	Kalipelus	DESA	63561
67	5	35.01.05.2004	Karanganyar	DESA	63561
68	5	35.01.05.2005	Katipugal	DESA	63561
69	5	35.01.05.2006	Klesem	DESA	63561
70	5	35.01.05.2007	Sidomulyo	DESA	63561
71	5	35.01.05.2008	Worawari	DESA	63561
72	5	35.01.05.2009	Mantren	DESA	63561
73	5	35.01.05.2010	Gawang	DESA	63561
74	5	35.01.05.2011	Kebonagung	DESA	63561
75	5	35.01.05.2012	Purwoasri	DESA	63561
76	5	35.01.05.2013	Banjarjo	DESA	63561
77	5	35.01.05.2014	Gembuk	DESA	63561
78	5	35.01.05.2015	Sanggrahan	DESA	63561
79	5	35.01.05.2016	Punjung	DESA	63561
80	5	35.01.05.2017	Wonogondo	DESA	63561
81	5	35.01.05.2018	Ketepung	DESA	63561
82	5	35.01.05.2019	Ketro	DESA	63561
83	6	35.01.06.2001	Mlati	DESA	63581
84	6	35.01.06.2002	Sedayu	DESA	63581
85	6	35.01.06.2003	Tremas	DESA	63581
86	6	35.01.06.2004	Arjosari	DESA	63581
87	6	35.01.06.2005	Gunungsari	DESA	63581
88	6	35.01.06.2006	Pagutan	DESA	63581
89	6	35.01.06.2007	Gembong	DESA	63581
90	6	35.01.06.2008	Borang	DESA	63581
91	6	35.01.06.2009	Gegeran	DESA	63581
92	6	35.01.06.2010	Kedungbendo	DESA	63581
93	6	35.01.06.2011	Mangunharjo	DESA	63581
94	6	35.01.06.2012	Jetiskidul	DESA	63581
95	6	35.01.06.2013	Temon	DESA	63581
96	6	35.01.06.2014	Karanggede	DESA	63581
97	6	35.01.06.2015	Gayuhan	DESA	63581
98	6	35.01.06.2016	Karangrejo	DESA	63581
99	6	35.01.06.2017	Jatimalang	DESA	63581
100	7	35.01.07.2001	Gondang	DESA	63584
101	7	35.01.07.2002	Mujing	DESA	63584
102	7	35.01.07.2003	Sempu	DESA	63584
103	7	35.01.07.2004	Nawangan	DESA	63584
104	7	35.01.07.2005	Tokawi	DESA	63584
105	7	35.01.07.2006	Jetis Lor	DESA	63584
106	7	35.01.07.2007	Penggung	DESA	63584
107	7	35.01.07.2008	Pakis Baru	DESA	63584
108	7	35.01.07.2009	Ngromo	DESA	63584
109	8	35.01.08.2001	Petungsinarang	DESA	63583
110	8	35.01.08.2002	Ngunut	DESA	63583
111	8	35.01.08.2003	Bandar	DESA	63583
112	8	35.01.08.2004	Kledung	DESA	63583
113	8	35.01.08.2005	Tumpuk	DESA	63583
114	8	35.01.08.2006	Watupatok	DESA	63583
115	8	35.01.08.2007	Bangunsari	DESA	63583
116	8	35.01.08.2008	Jeruk	DESA	63583
117	9	35.01.09.2001	Kebondalem	DESA	63582
118	9	35.01.09.2002	Gedangan	DESA	63582
119	9	35.01.09.2003	Ngreco	DESA	63582
120	9	35.01.09.2004	Kasihan	DESA	63582
121	9	35.01.09.2005	Pucangombo	DESA	63582
122	9	35.01.09.2006	Gemaharjo	DESA	63582
123	9	35.01.09.2007	Ploso	DESA	63582
124	9	35.01.09.2008	Tegalombo	DESA	63582
125	9	35.01.09.2009	Kemuning	DESA	63582
126	9	35.01.09.2010	Tahunan	DESA	63582
127	9	35.01.09.2011	Tahunan Baru	DESA	63582
128	10	35.01.10.2001	Jetak	DESA	63571
129	10	35.01.10.2002	Nglaran	DESA	63571
130	10	35.01.10.2003	Wonoanti	DESA	63571
131	10	35.01.10.2004	Padi	DESA	63571
132	10	35.01.10.2005	Kluwih	DESA	63571
133	10	35.01.10.2006	Bungur	DESA	63571
134	10	35.01.10.2007	Tulakan	DESA	63571
135	10	35.01.10.2008	Jatigunung	DESA	63571
136	10	35.01.10.2009	Gasang	DESA	63571
137	10	35.01.10.2010	Kalikuning	DESA	63571
138	10	35.01.10.2011	Ngile	DESA	63571
139	10	35.01.10.2012	Bubakan	DESA	63571
140	10	35.01.10.2013	Losari	DESA	63571
141	10	35.01.10.2014	Ngumbul	DESA	63571
142	10	35.01.10.2015	Wonosidi	DESA	63571
143	10	35.01.10.2016	Ketro	DESA	63571
144	10	35.01.10.2017	Ketro Harjo	DESA	63571
145	11	35.01.11.2001	Sidomulyo	DESA	63572
146	11	35.01.11.2002	Hadiwarno	DESA	63572
147	11	35.01.11.2003	Tanjungpuro	DESA	63572
148	11	35.01.11.2004	Hadiluwih	DESA	63572
149	11	35.01.11.2005	Pagerejo	DESA	63572
150	11	35.01.11.2006	Wiyoro	DESA	63572
151	11	35.01.11.2007	Ngadirojo	DESA	63572
152	11	35.01.11.2008	Bogoharjo	DESA	63572
153	11	35.01.11.2009	Cokrokembang	DESA	63572
154	11	35.01.11.2010	Bodag	DESA	63572
155	11	35.01.11.2011	Tanjunglor	DESA	63572
156	11	35.01.11.2012	Nogosari	DESA	63572
157	11	35.01.11.2013	Cangkring	DESA	63572
158	11	35.01.11.2014	Wonodadi Wetan	DESA	63572
159	11	35.01.11.2015	Wonodadi Kulon	DESA	63572
160	11	35.01.11.2016	Wonokarto	DESA	63572
161	11	35.01.11.2017	Wonosobo	DESA	63572
162	11	35.01.11.2018	Wonoasri	DESA	63572
163	12	35.01.12.2001	Pagerkidul	DESA	63573
164	12	35.01.12.2002	Pagerlor	DESA	63573
165	12	35.01.12.2003	Sukorejo	DESA	63573
166	12	35.01.12.2004	Sudimoro	DESA	63573
167	12	35.01.12.2005	Ketanggung	DESA	63573
168	12	35.01.12.2006	Klepu	DESA	63573
169	12	35.01.12.2007	Sembowo	DESA	63573
170	12	35.01.12.2008	Karangmulyo	DESA	63573
171	12	35.01.12.2009	Gunungrejo	DESA	63573
172	12	35.01.12.2010	Sumberejo	DESA	63573
173	13	35.02.01.2001	Tugurejo	DESA	63463
174	13	35.02.01.2002	Senepo	DESA	63463
175	13	35.02.01.2003	Slahung	DESA	63463
176	13	35.02.01.2004	Caluk	DESA	63463
177	13	35.02.01.2005	Broto	DESA	63463
178	13	35.02.01.2006	Menggare	DESA	63463
179	13	35.02.01.2007	Kambeng	DESA	63463
180	13	35.02.01.2008	Wates	DESA	63463
181	13	35.02.01.2009	Ngilo-Ilo	DESA	63463
182	13	35.02.01.2010	Duri	DESA	63463
183	13	35.02.01.2011	Ngloning	DESA	63463
184	13	35.02.01.2012	Plancungan	DESA	63463
185	13	35.02.01.2013	Jebeng	DESA	63463
186	13	35.02.01.2014	Galak	DESA	63463
187	13	35.02.01.2015	Truneng	DESA	63463
188	13	35.02.01.2016	Simo	DESA	63463
189	13	35.02.01.2017	Crabak	DESA	63463
190	13	35.02.01.2018	Mojopitu	DESA	63463
191	13	35.02.01.2019	Gundik	DESA	63463
192	13	35.02.01.2020	Nailan	DESA	63463
193	13	35.02.01.2021	Gombang	DESA	63463
194	13	35.02.01.2022	Janti	DESA	63463
195	14	35.02.02.2001	Wonodadi	DESA	63464
196	14	35.02.02.2002	Sendang	DESA	63464
197	14	35.02.02.2003	Baosan Kidul	DESA	63464
198	14	35.02.02.2004	Binade	DESA	63464
199	14	35.02.02.2005	Mrayan	DESA	63464
200	14	35.02.02.2006	Baosan Lor	DESA	63464
201	14	35.02.02.2007	Temon	DESA	63464
202	14	35.02.02.2008	Selur	DESA	63464
203	14	35.02.02.2009	Ngrayun	DESA	63464
204	14	35.02.02.2010	Cepoko	DESA	63464
205	14	35.02.02.2011	Gedangan	DESA	63464
206	15	35.02.03.2001	Pelem	DESA	63462
207	15	35.02.03.2002	Koripan	DESA	63462
208	15	35.02.03.2003	Bekare	DESA	63462
209	15	35.02.03.2004	Nambak	DESA	63462
210	15	35.02.03.2005	Kalisat	DESA	63462
211	15	35.02.03.2006	Munggu	DESA	63462
212	15	35.02.03.2007	Pager	DESA	63462
213	15	35.02.03.2008	Belang	DESA	63462
214	15	35.02.03.2009	Bungkal	DESA	63462
215	15	35.02.03.2010	Ketonggo	DESA	63462
216	15	35.02.03.2011	Kunti	DESA	63462
217	15	35.02.03.2012	Bancar	DESA	63462
218	15	35.02.03.2013	Padas	DESA	63462
219	15	35.02.03.2014	Bungu	DESA	63462
220	15	35.02.03.2015	Kupuk	DESA	63462
221	15	35.02.03.2016	Sambilawang	DESA	63462
222	15	35.02.03.2017	Kwajon	DESA	63462
223	15	35.02.03.2018	Bediwetan	DESA	63462
224	15	35.02.03.2019	Bedikulon	DESA	63462
225	16	35.02.04.2001	Gajah	DESA	63474
226	16	35.02.04.2002	Wringinanom	DESA	63474
227	16	35.02.04.2003	Ngadisanan	DESA	63474
228	16	35.02.04.2004	Maguwan	DESA	63474
229	16	35.02.04.2005	Nglewan	DESA	63474
230	16	35.02.04.2006	Bedingin	DESA	63474
231	16	35.02.04.2007	Bancangan	DESA	63474
232	16	35.02.04.2008	Campurejo	DESA	63474
233	16	35.02.04.2009	Campursari	DESA	63474
234	16	35.02.04.2010	Bulu	DESA	63474
235	16	35.02.04.2011	Sambit	DESA	63474
236	16	35.02.04.2012	Besuki	DESA	63474
237	16	35.02.04.2013	Wilangan	DESA	63474
238	16	35.02.04.2014	Bangsalan	DESA	63474
239	16	35.02.04.2015	Kemuning	DESA	63474
240	16	35.02.04.2016	Jrakah	DESA	63474
241	17	35.02.05.2001	Tumpuk	DESA	63475
242	17	35.02.05.2002	Pangkal	DESA	63475
243	17	35.02.05.2003	Tumpak Pelem	DESA	63475
244	17	35.02.05.2004	Tempuran	DESA	63475
245	17	35.02.05.2005	Sriti	DESA	63475
246	17	35.02.05.2006	Temon	DESA	63475
247	17	35.02.05.2007	Sawoo	DESA	63475
248	17	35.02.05.2008	Prayungan	DESA	63475
249	17	35.02.05.2009	Tugurejo	DESA	63475
250	17	35.02.05.2010	Grogol	DESA	63475
251	17	35.02.05.2011	Ketro	DESA	63475
252	17	35.02.05.2012	Kori	DESA	63475
253	17	35.02.05.2013	Bondrang	DESA	63475
254	17	35.02.05.2014	Ngindeng	DESA	63475
255	18	35.02.06.2001	Ngadirojo	DESA	63482
256	18	35.02.06.2002	Klepu	DESA	63482
257	18	35.02.06.2003	Suru	DESA	63482
258	18	35.02.06.2004	Sooko	DESA	63482
259	18	35.02.06.2005	Bedoho	DESA	63482
260	18	35.02.06.2006	Jurug	DESA	63482
261	19	35.02.07.2001	Karangpatihan	DESA	63481
262	19	35.02.07.2002	Tegalrejo	DESA	63481
263	19	35.02.07.2003	Bedrug	DESA	63481
264	19	35.02.07.2004	Wagir Kidul	DESA	63481
265	19	35.02.07.2005	Singgahan	DESA	63481
266	19	35.02.07.2006	Patik	DESA	63481
267	19	35.02.07.2007	Pulung	DESA	63481
268	19	35.02.07.2008	Pulung Merdiko	DESA	63481
269	19	35.02.07.2009	Sidoharjo	DESA	63481
270	19	35.02.07.2010	Wotan	DESA	63481
271	19	35.02.07.2011	Plunturan	DESA	63481
272	19	35.02.07.2012	Pomahan	DESA	63481
273	19	35.02.07.2013	Kesugihan	DESA	63481
274	19	35.02.07.2014	Serag	DESA	63481
275	19	35.02.07.2015	Wayang	DESA	63481
276	19	35.02.07.2016	Munggung	DESA	63481
277	19	35.02.07.2017	Bekiring	DESA	63481
278	19	35.02.07.2018	Banaran	DESA	63481
279	20	35.02.08.2001	Tugu	DESA	63472
280	20	35.02.08.2002	Candi	DESA	63472
281	20	35.02.08.2003	Totokan	DESA	63472
282	20	35.02.08.2004	Ngrukem	DESA	63472
283	20	35.02.08.2005	Siwalan	DESA	63472
284	20	35.02.08.2006	Joresan	DESA	63472
285	20	35.02.08.2007	Nglumpang	DESA	63472
286	20	35.02.08.2008	Gontor	DESA	63472
287	20	35.02.08.2009	Gandu	DESA	63472
288	20	35.02.08.2010	Jabung	DESA	63472
289	20	35.02.08.2011	Bajang	DESA	63472
290	20	35.02.08.2012	Mlarak	DESA	63472
291	20	35.02.08.2013	Serangan	DESA	63472
292	20	35.02.08.2014	Suren	DESA	63472
293	20	35.02.08.2015	Kaponan	DESA	63472
294	21	35.02.09.2001	Ngasinan	DESA	63473
295	21	35.02.09.2002	Kutu Kulon	DESA	63473
296	21	35.02.09.2003	Kutu Wetan	DESA	63473
297	21	35.02.09.2004	Kradenan	DESA	63473
298	21	35.02.09.2005	Mojomati	DESA	63473
299	21	35.02.09.2006	Coper	DESA	63473
300	21	35.02.09.2007	Mojorejo	DESA	63473
301	21	35.02.09.2008	Karanggebang	DESA	63473
302	21	35.02.09.2009	Jetis	DESA	63473
303	21	35.02.09.2010	Tegalsari	DESA	63473
304	21	35.02.09.2011	Wonoketro	DESA	63473
305	21	35.02.09.2012	Josari	DESA	63473
306	21	35.02.09.2013	Turi	DESA	63473
307	21	35.02.09.2014	Winong	DESA	63473
308	22	35.02.10.1017	Ronowijayan	KELURAHAN	63471
309	22	35.02.10.1018	Mangunsuman	KELURAHAN	63471
310	22	35.02.10.2001	Demangan	DESA	63471
311	22	35.02.10.2002	Ngabar	DESA	63471
312	22	35.02.10.2003	Madusari	DESA	63471
313	22	35.02.10.2004	Beton	DESA	63471
314	22	35.02.10.2005	Sekaran	DESA	63471
315	22	35.02.10.2006	Brahu	DESA	63471
316	22	35.02.10.2007	Kepuhrubuh	DESA	63471
317	22	35.02.10.2008	Sawuh	DESA	63471
318	22	35.02.10.2009	Jarak	DESA	63471
319	22	35.02.10.2010	Tranjang	DESA	63471
320	22	35.02.10.2011	Pijeran	DESA	63471
321	22	35.02.10.2012	Manuk	DESA	63471
322	22	35.02.10.2013	Siman	DESA	63471
323	22	35.02.10.2014	Patihan Kidul	DESA	63471
324	22	35.02.10.2015	Ronosentanan	DESA	63471
325	22	35.02.10.2016	Tajug	DESA	63471
326	23	35.02.11.2001	Pandak	DESA	63461
327	23	35.02.11.2002	Bulu Kidul	DESA	63461
328	23	35.02.11.2003	Bulak	DESA	63461
329	23	35.02.11.2004	Ngendut	DESA	63461
330	23	35.02.11.2005	Karangpatihan	DESA	63461
331	23	35.02.11.2006	Sumberejo	DESA	63461
332	23	35.02.11.2007	Ngumpul	DESA	63461
333	23	35.02.11.2008	Ngraket	DESA	63461
334	23	35.02.11.2009	Dadapan	DESA	63461
335	23	35.02.11.2010	Singkil	DESA	63461
336	23	35.02.11.2011	Karangan	DESA	63461
337	23	35.02.11.2012	Bajang	DESA	63461
338	23	35.02.11.2013	Balong	DESA	63461
339	23	35.02.11.2014	Jalen	DESA	63461
340	23	35.02.11.2015	Karangmojo	DESA	63461
341	23	35.02.11.2016	Sedarat	DESA	63461
342	23	35.02.11.2017	Purworejo	DESA	63461
343	23	35.02.11.2018	Tatung	DESA	63461
344	23	35.02.11.2019	Muneng	DESA	63461
345	23	35.02.11.2020	Ngampel	DESA	63461
346	24	35.02.12.2001	Tegalombo	DESA	63451
347	24	35.02.12.2002	Nongkodono	DESA	63451
348	24	35.02.12.2003	Sukosari	DESA	63451
349	24	35.02.12.2004	Ngrandu	DESA	63451
350	24	35.02.12.2005	Nglarangan	DESA	63451
351	24	35.02.12.2006	Bringin	DESA	63451
352	24	35.02.12.2007	Pengkol	DESA	63451
353	24	35.02.12.2008	Gabel	DESA	63451
354	24	35.02.12.2009	Ciluk	DESA	63451
355	24	35.02.12.2010	Semanding	DESA	63451
356	24	35.02.12.2011	Tosanan	DESA	63451
357	24	35.02.12.2012	Maron	DESA	63451
358	24	35.02.12.2013	Somoroto	DESA	63451
359	24	35.02.12.2014	Plosojenar	DESA	63451
360	24	35.02.12.2015	Carat	DESA	63451
361	24	35.02.12.2016	Kauman	DESA	63451
362	25	35.02.13.2001	Dayakan	DESA	63455
363	25	35.02.13.2002	Karangan	DESA	63455
364	25	35.02.13.2003	Tanjunggunung	DESA	63455
365	25	35.02.13.2004	Karangjoho	DESA	63455
366	25	35.02.13.2005	Tanjungrejo	DESA	63455
367	25	35.02.13.2006	Bandaralim	DESA	63455
368	25	35.02.13.2007	Kapuran	DESA	63455
369	25	35.02.13.2008	Watubonang	DESA	63455
370	25	35.02.13.2009	Biting	DESA	63455
371	25	35.02.13.2010	Badegan	DESA	63455
372	26	35.02.14.2001	Sampung	DESA	63454
373	26	35.02.14.2002	Pohijo	DESA	63454
374	26	35.02.14.2003	Jenangan	DESA	63454
375	26	35.02.14.2004	Nglurup	DESA	63454
376	26	35.02.14.2005	Tulung	DESA	63454
377	26	35.02.14.2006	Carangrejo	DESA	63454
378	26	35.02.14.2007	Pagerukir	DESA	63454
379	26	35.02.14.2008	Kunti	DESA	63454
380	26	35.02.14.2009	Glinggang	DESA	63454
381	26	35.02.14.2010	Gelangkulon	DESA	63454
382	26	35.02.14.2011	Karangwaluh	DESA	63454
383	26	35.02.14.2012	Ringinputih	DESA	63454
384	27	35.02.15.2001	Sukorejo	DESA	63453
385	27	35.02.15.2002	Bangunrejo	DESA	63453
386	27	35.02.15.2003	Sidorejo	DESA	63453
387	27	35.02.15.2004	Nambangrejo	DESA	63453
388	27	35.02.15.2005	Lengkong	DESA	63453
389	27	35.02.15.2006	Gelang Lor	DESA	63453
390	27	35.02.15.2007	Serangan	DESA	63453
391	27	35.02.15.2008	Nampan	DESA	63453
392	27	35.02.15.2009	Kranggan	DESA	63453
393	27	35.02.15.2010	Golan	DESA	63453
394	27	35.02.15.2011	Prajegan	DESA	63453
395	27	35.02.15.2012	Kedungbanteng	DESA	63453
396	27	35.02.15.2013	Karanglo Lor	DESA	63453
397	27	35.02.15.2014	Gegeran	DESA	63453
398	27	35.02.15.2015	Gandukepuh	DESA	63453
399	27	35.02.15.2016	Kalimalang	DESA	63453
400	27	35.02.15.2017	Sragi	DESA	63453
401	27	35.02.15.2018	Morosari	DESA	63453
402	28	35.02.16.1001	Kertosari	KELURAHAN	63491
403	28	35.02.16.1003	Patihan Wetan	KELURAHAN	63491
404	28	35.02.16.1005	Kadipaten	KELURAHAN	63491
405	28	35.02.16.2002	Cekok	DESA	63491
406	28	35.02.16.2004	Japan	DESA	63491
407	28	35.02.16.2006	Gupolo	DESA	63491
408	28	35.02.16.2007	Polorejo	DESA	63491
409	28	35.02.16.2008	Bareng	DESA	63491
410	28	35.02.16.2009	Ngunut	DESA	63491
411	28	35.02.16.2010	Sukosari	DESA	63491
412	28	35.02.16.2011	Lembah	DESA	63491
413	28	35.02.16.2012	Pondok	DESA	63491
414	28	35.02.16.2013	Babadan	DESA	63491
415	28	35.02.16.2014	Purwosari	DESA	63491
416	28	35.02.16.2015	Trisono	DESA	63491
417	29	35.02.17.1001	Paju	KELURAHAN	63415
418	29	35.02.17.1002	Brotonegaran	KELURAHAN	63419
419	29	35.02.17.1003	Pakunden	KELURAHAN	63416
420	29	35.02.17.1004	Kepatihan	KELURAHAN	63416
421	29	35.02.17.1005	Surodikraman	KELURAHAN	63419
422	29	35.02.17.1006	Purbosuman	KELURAHAN	63417
423	29	35.02.17.1007	Tonatan	KELURAHAN	63418
424	29	35.02.17.1008	Bangunsari	KELURAHAN	63419
425	29	35.02.17.1009	Tamanarum	KELURAHAN	63419
426	29	35.02.17.1010	Kauman	KELURAHAN	63414
427	29	35.02.17.1011	Tambakbayan	KELURAHAN	63419
428	29	35.02.17.1012	Pinggirsari	KELURAHAN	63419
429	29	35.02.17.1013	Mangkujayan	KELURAHAN	63413
430	29	35.02.17.1014	Banyudono	KELURAHAN	63411
431	29	35.02.17.1015	Nologaten	KELURAHAN	63411
432	29	35.02.17.1016	Cokromenggalan	KELURAHAN	63411
433	29	35.02.17.1017	Keniten	KELURAHAN	63412
434	29	35.02.17.1018	Jingglong	KELURAHAN	63411
435	29	35.02.17.1019	Beduri	KELURAHAN	63412
436	30	35.02.18.1001	Setono	KELURAHAN	63492
437	30	35.02.18.1002	Singosaren	KELURAHAN	63492
438	30	35.02.18.2003	Mrican	DESA	63492
439	30	35.02.18.2004	Plalangan	DESA	63492
440	30	35.02.18.2005	Nglayang	DESA	63492
441	30	35.02.18.2006	Jenangan	DESA	63492
442	30	35.02.18.2007	Jimbe	DESA	63492
443	30	35.02.18.2008	Ngrupit	DESA	63492
444	30	35.02.18.2009	Pintu	DESA	63492
445	30	35.02.18.2010	Sedah	DESA	63492
446	30	35.02.18.2011	Panjeng	DESA	63492
447	30	35.02.18.2012	Sraten	DESA	63492
448	30	35.02.18.2013	Semanding	DESA	63492
449	30	35.02.18.2014	Tanjungsari	DESA	63492
450	30	35.02.18.2015	Paringan	DESA	63492
451	30	35.02.18.2016	Wates	DESA	63492
452	30	35.02.18.2017	Kemiri	DESA	63492
453	31	35.02.19.2001	Ngrogung	DESA	63493
454	31	35.02.19.2002	Sahang	DESA	63493
455	31	35.02.19.2003	Wagir Lor	DESA	63493
456	31	35.02.19.2004	Talun	DESA	63493
457	31	35.02.19.2005	Gondowido	DESA	63493
458	31	35.02.19.2006	Pupus	DESA	63493
459	31	35.02.19.2007	Ngebel	DESA	63493
460	31	35.02.19.2008	Sempu	DESA	63493
461	32	35.02.20.2001	Jonggol	DESA	63456
462	32	35.02.20.2002	Poko	DESA	63456
463	32	35.02.20.2003	Sendang	DESA	63456
464	32	35.02.20.2004	Bringinan	DESA	63456
465	32	35.02.20.2005	Karanglo Kidul	DESA	63456
466	32	35.02.20.2006	Krebet	DESA	63456
467	32	35.02.20.2007	Bulu Lor	DESA	63456
468	32	35.02.20.2008	Jambon	DESA	63456
469	32	35.02.20.2009	Blembem	DESA	63456
470	32	35.02.20.2010	Pulosari	DESA	63456
471	32	35.02.20.2011	Menang	DESA	63456
472	32	35.02.20.2012	Srandil	DESA	63456
473	32	35.02.20.2013	Sidoharjo	DESA	63456
474	33	35.02.21.2001	Bareng	DESA	63418
475	33	35.02.21.2002	Tambang	DESA	63418
476	33	35.02.21.2003	Krisik	DESA	63418
477	33	35.02.21.2004	Pudak Wetan	DESA	63418
478	33	35.02.21.2005	Banjarejo	DESA	63418
479	33	35.02.21.2006	Pudak Kulon	DESA	63418
480	34	35.03.01.2001	Besuki	DESA	66364
481	34	35.03.01.2002	Terbis	DESA	66364
482	34	35.03.01.2003	Karangtengah	DESA	66364
483	34	35.03.01.2004	Wonocoyo	DESA	66364
484	34	35.03.01.2005	Depok	DESA	66364
485	34	35.03.01.2006	Kertosono	DESA	66364
486	34	35.03.01.2007	Gayam	DESA	66364
487	34	35.03.01.2008	Panggul	DESA	66364
488	34	35.03.01.2009	Bodag	DESA	66364
489	34	35.03.01.2010	Tangkil	DESA	66364
490	34	35.03.01.2011	Nglebeng	DESA	66364
491	34	35.03.01.2012	Banjar	DESA	66364
492	34	35.03.01.2013	Ngrencak	DESA	66364
493	34	35.03.01.2014	Barang	DESA	66364
494	34	35.03.01.2015	Sawahan	DESA	66364
495	34	35.03.01.2016	Manggis	DESA	66364
496	34	35.03.01.2017	Ngrambingan	DESA	66364
497	35	35.03.02.2001	Ngulungkulon	DESA	66365
498	35	35.03.02.2002	Sobo	DESA	66365
499	35	35.03.02.2003	Ngulungwetan	DESA	66365
500	35	35.03.02.2004	Craken	DESA	66365
501	35	35.03.02.2005	Masaran	DESA	66365
502	35	35.03.02.2006	Tawing	DESA	66365
503	35	35.03.02.2007	Karangturi	DESA	66365
504	35	35.03.02.2008	Munjungan	DESA	66365
505	35	35.03.02.2009	Besuki	DESA	66365
506	35	35.03.02.2010	Bendoroto	DESA	66365
507	35	35.03.02.2011	Bangun	DESA	66365
508	36	35.03.03.2001	Sidomulyo	DESA	66362
509	36	35.03.03.2002	Puyung	DESA	66362
510	36	35.03.03.2003	Joho	DESA	66362
511	36	35.03.03.2004	Kembangan	DESA	66362
512	36	35.03.03.2005	Pakel	DESA	66362
513	36	35.03.03.2006	Pule	DESA	66362
514	36	35.03.03.2007	Tanggaran	DESA	66362
515	36	35.03.03.2008	Karanganyar	DESA	66362
516	36	35.03.03.2009	Jombok	DESA	66362
517	36	35.03.03.2010	Sukokidul	DESA	66362
518	37	35.03.04.2001	Cakul	DESA	66363
519	37	35.03.04.2002	Siki	DESA	66363
520	37	35.03.04.2003	Watuagung	DESA	66363
521	37	35.03.04.2004	Pandean	DESA	66363
522	37	35.03.04.2005	Petung	DESA	66363
523	37	35.03.04.2006	Salamwates	DESA	66363
524	37	35.03.04.2007	Dongko	DESA	66363
525	37	35.03.04.2008	Sumberbening	DESA	66363
526	37	35.03.04.2009	Ngerdani	DESA	66363
527	37	35.03.04.2010	Pringapus	DESA	66363
528	38	35.03.05.2001	Nglinggis	DESA	66352
529	38	35.03.05.2002	Gading	DESA	66352
530	38	35.03.05.2003	Duren	DESA	66352
531	38	35.03.05.2004	Pucanganak	DESA	66352
532	38	35.03.05.2005	Ngepeh	DESA	66352
533	38	35.03.05.2006	Jambu	DESA	66352
534	38	35.03.05.2007	Dermosari	DESA	66352
535	38	35.03.05.2008	Sukorejo	DESA	66352
536	38	35.03.05.2009	Tumpuk	DESA	66352
537	38	35.03.05.2010	Winong	DESA	66352
538	38	35.03.05.2011	Tegaren	DESA	66352
539	38	35.03.05.2012	Gondang	DESA	66352
540	38	35.03.05.2013	Nglongsor	DESA	66352
541	38	35.03.05.2014	Banaran	DESA	66318
542	38	35.03.05.2015	Prambon	DESA	66352
543	39	35.03.06.2001	Kayen	DESA	66361
544	39	35.03.06.2002	Jati	DESA	66361
545	39	35.03.06.2003	Karangan	DESA	66361
546	39	35.03.06.2004	Kerjo	DESA	66361
547	39	35.03.06.2005	Kedungsigit	DESA	66361
548	39	35.03.06.2006	Salamrejo	DESA	66361
549	39	35.03.06.2007	Sukowetan	DESA	66361
550	39	35.03.06.2008	Ngentrong	DESA	66361
551	39	35.03.06.2009	Sumber	DESA	66361
552	39	35.03.06.2010	Buluagung	DESA	66361
553	39	35.03.06.2011	Sumberingin	DESA	66361
554	39	35.03.06.2012	Jatiprahu	DESA	66361
555	40	35.03.07.2001	Ngadimulyo	DESA	66373
556	40	35.03.07.2002	Bogoran	DESA	66373
557	40	35.03.07.2003	Timahan	DESA	66373
558	40	35.03.07.2004	Bendoagung	DESA	66373
559	40	35.03.07.2005	Karangrejo	DESA	66373
560	40	35.03.07.2006	Sugihan	DESA	66373
561	40	35.03.07.2007	Senden	DESA	66373
562	41	35.03.08.2001	Karanggandu	DESA	66382
563	41	35.03.08.2002	Sawahan	DESA	66382
564	41	35.03.08.2003	Dukuh	DESA	66382
565	41	35.03.08.2004	Pakel	DESA	66382
566	41	35.03.08.2005	Margomulyo	DESA	66382
567	41	35.03.08.2006	Ngembel	DESA	66382
568	41	35.03.08.2007	Slawe	DESA	66382
569	41	35.03.08.2008	Gemaharjo	DESA	66382
570	41	35.03.08.2009	Watulimo	DESA	66382
571	41	35.03.08.2010	Watuagung	DESA	66382
572	41	35.03.08.2011	Prigi	DESA	66382
573	41	35.03.08.2012	Tasikmadu	DESA	66382
574	42	35.03.09.2001	Masaran	DESA	66351
575	42	35.03.09.2002	Sengon	DESA	66351
576	42	35.03.09.2003	Surenlor	DESA	66351
577	42	35.03.09.2004	Sumurup	DESA	66351
578	42	35.03.09.2005	Srabah	DESA	66351
579	42	35.03.09.2006	Dompyong	DESA	66351
580	42	35.03.09.2007	Depok	DESA	66351
581	42	35.03.09.2008	Botoputih	DESA	66351
582	43	35.03.10.2001	Ngrayung	DESA	66372
583	43	35.03.10.2002	Wonorejo	DESA	66372
584	43	35.03.10.2003	Sukorejo	DESA	66372
585	43	35.03.10.2004	Wonoanti	DESA	66372
586	43	35.03.10.2005	Jajar	DESA	66372
587	43	35.03.10.2006	Gandusari	DESA	66372
588	43	35.03.10.2007	Widoro	DESA	66372
589	43	35.03.10.2008	Karanganyar	DESA	66372
590	43	35.03.10.2009	Melis	DESA	66372
591	43	35.03.10.2010	Krandegan	DESA	66372
592	43	35.03.10.2011	Sukorame	DESA	66372
593	44	35.03.11.1002	Tamanan	KELURAHAN	66312
594	44	35.03.11.1003	Ngantru	KELURAHAN	66311
595	44	35.03.11.1005	Kelutan	KELURAHAN	66313
596	44	35.03.11.1006	Surodakan	KELURAHAN	66316
597	44	35.03.11.1007	Sumbergedong	KELURAHAN	66315
598	44	35.03.11.2001	Ngares	DESA	66319
599	44	35.03.11.2004	Karangsoko	DESA	66319
600	44	35.03.11.2008	Sambirejo	DESA	66314
601	44	35.03.11.2009	Sumberdadi	DESA	66319
602	44	35.03.11.2010	Rejowinangun	DESA	66317
603	44	35.03.11.2011	Sukosari	DESA	66318
604	44	35.03.11.2012	Parakan	DESA	66317
605	44	35.03.11.2013	Dawuhan	DESA	66318
606	45	35.03.12.2001	Wonocoyo	DESA	66371
607	45	35.03.12.2002	Ngetal	DESA	66371
608	45	35.03.12.2003	Ngadirenggo	DESA	66371
609	45	35.03.12.2004	Pogalan	DESA	66371
610	45	35.03.12.2005	Ngulankulon	DESA	66371
611	45	35.03.12.2006	Bendorejo	DESA	66371
612	45	35.03.12.2007	Gembleb	DESA	66371
613	45	35.03.12.2008	Ngadirejo	DESA	66371
614	45	35.03.12.2009	Ngulanwetan	DESA	66371
615	45	35.03.12.2010	Kedunglurah	DESA	66371
616	46	35.03.13.2001	Ngadisuko	DESA	66381
617	46	35.03.13.2002	Gador	DESA	66381
618	46	35.03.13.2003	Kendalrejo	DESA	66381
619	46	35.03.13.2004	Semarum	DESA	66381
620	46	35.03.13.2005	Sumberejo	DESA	66381
621	46	35.03.13.2006	Durenan	DESA	66381
622	46	35.03.13.2007	Pakis	DESA	66381
623	46	35.03.13.2008	Pandean	DESA	66381
624	46	35.03.13.2009	Panggungsari	DESA	66381
625	46	35.03.13.2010	Sumbergayam	DESA	66381
626	46	35.03.13.2011	Kamulan	DESA	66381
627	46	35.03.13.2012	Malasan	DESA	66381
628	46	35.03.13.2013	Baruharjo	DESA	66381
629	46	35.03.13.2014	Karanganom	DESA	66381
630	47	35.03.14.2001	Puru	DESA	66360
631	47	35.03.14.2002	Wonokerto	DESA	66360
632	47	35.03.14.2003	Nglebo	DESA	66360
633	47	35.03.14.2004	Ngrandu	DESA	66360
634	47	35.03.14.2005	Gamping	DESA	66360
635	47	35.03.14.2006	Suruh	DESA	66360
636	47	35.03.14.2007	Mlinjon	DESA	66360
637	48	35.04.01.1001	Kedungsoko	KELURAHAN	66215
638	48	35.04.01.1002	Tertek	KELURAHAN	66216
639	48	35.04.01.1003	Karangwaru	KELURAHAN	66217
640	48	35.04.01.1004	Tamanan	KELURAHAN	66217
641	48	35.04.01.1005	Jepun	KELURAHAN	66218
642	48	35.04.01.1006	Bago	KELURAHAN	66218
643	48	35.04.01.1007	Kepatihan	KELURAHAN	66219
644	48	35.04.01.1008	Kenayan	KELURAHAN	66212
645	48	35.04.01.1009	Kampungdalem	KELURAHAN	66212
646	48	35.04.01.1010	Kauman	KELURAHAN	66219
647	48	35.04.01.1011	Kutoanyar	KELURAHAN	66215
648	48	35.04.01.1012	Sembung	KELURAHAN	66219
649	48	35.04.01.1013	Panggungrejo	KELURAHAN	66214
650	48	35.04.01.1014	Botoran	KELURAHAN	66213
651	49	35.04.02.2001	Wajak Kidul	DESA	66235
652	49	35.04.02.2002	Sanggrahan	DESA	66235
653	49	35.04.02.2003	Pucung Kidul	DESA	66235
654	49	35.04.02.2004	Boyolangu	DESA	66235
655	49	35.04.02.2005	Ngranti	DESA	66235
656	49	35.04.02.2006	Kendalbulur	DESA	66235
657	49	35.04.02.2007	Bono	DESA	66235
658	49	35.04.02.2008	Waung	DESA	66235
659	49	35.04.02.2009	Moyoketen	DESA	66235
660	49	35.04.02.2010	Wajak Lor	DESA	66235
661	49	35.04.02.2011	Karangrejo	DESA	66235
662	49	35.04.02.2012	Kepuh	DESA	66234
663	49	35.04.02.2013	Tanjungsari	DESA	66235
664	49	35.04.02.2014	Serut	DESA	66235
665	49	35.04.02.2015	Beji	DESA	66233
666	49	35.04.02.2016	Sobontoro	DESA	66232
667	49	35.04.02.2017	Gedangsewu	DESA	66231
668	50	35.04.03.2001	Plosokandang	DESA	66221
669	50	35.04.03.2002	Tunggulsari	DESA	66222
670	50	35.04.03.2003	Ringinpitu	DESA	66223
671	50	35.04.03.2004	Loderesan	DESA	66229
672	50	35.04.03.2005	Bulusari	DESA	66229
673	50	35.04.03.2006	Bangoan	DESA	66229
674	50	35.04.03.2007	Boro	DESA	66229
675	50	35.04.03.2008	Tapan	DESA	66229
676	50	35.04.03.2009	Rejoagung	DESA	66225
677	50	35.04.03.2010	Kedungwaru	DESA	66224
678	50	35.04.03.2011	Plandaan	DESA	66229
679	50	35.04.03.2012	Ketanon	DESA	66226
680	50	35.04.03.2013	Tawangsari	DESA	66227
681	50	35.04.03.2014	Mangunsari	DESA	66228
682	50	35.04.03.2015	Winong	DESA	66229
683	50	35.04.03.2016	Majan	DESA	66229
684	50	35.04.03.2017	Simo	DESA	66229
685	50	35.04.03.2018	Gendingan	DESA	66229
686	50	35.04.03.2019	Ngujang	DESA	66229
687	51	35.04.04.2001	Pakel	DESA	66252
688	51	35.04.04.2002	Pucung Lor	DESA	66252
689	51	35.04.04.2003	Srikaton	DESA	66252
690	51	35.04.04.2004	Padangan	DESA	66252
691	51	35.04.04.2005	Banjarsari	DESA	66252
692	51	35.04.04.2006	Pulerejo	DESA	66252
693	51	35.04.04.2007	Bendosari	DESA	66252
694	51	35.04.04.2008	Ngantru	DESA	66252
695	51	35.04.04.2009	Mojoagung	DESA	66252
696	51	35.04.04.2010	Batokan	DESA	66252
697	51	35.04.04.2011	Kepuhrejo	DESA	66252
698	51	35.04.04.2012	Pojok	DESA	66252
699	51	35.04.04.2013	Pinggirsari	DESA	66252
700	52	35.04.05.2001	Bolorejo	DESA	66261
701	52	35.04.05.2002	Kauman	DESA	66261
702	52	35.04.05.2003	Balerejo	DESA	66261
703	52	35.04.05.2004	Batangsaren	DESA	66261
704	52	35.04.05.2005	Panggungrejo	DESA	66261
705	52	35.04.05.2006	Kalangbret	DESA	66261
706	52	35.04.05.2007	Sidorejo	DESA	66261
707	52	35.04.05.2008	Mojosari	DESA	66261
708	52	35.04.05.2009	Karanganom	DESA	66261
709	52	35.04.05.2010	Pucangan	DESA	66261
710	52	35.04.05.2011	Kates	DESA	66261
711	52	35.04.05.2012	Banaran	DESA	66261
712	52	35.04.05.2013	Jatimulyo	DESA	66261
713	53	35.04.06.2001	Wonorejo	DESA	66262
714	53	35.04.06.2002	Kedungcangkring	DESA	66262
715	53	35.04.06.2003	Mulyosari	DESA	66262
716	53	35.04.06.2004	Segawe	DESA	66262
717	53	35.04.06.2005	Samar	DESA	66262
718	53	35.04.06.2006	Penjor	DESA	66262
719	53	35.04.06.2007	Pagerwojo	DESA	66262
720	53	35.04.06.2008	Kradinan	DESA	66262
721	53	35.04.06.2009	Sidomulyo	DESA	66262
722	53	35.04.06.2010	Gondanggunung	DESA	66262
723	53	35.04.06.2011	Gambiran	DESA	66262
724	54	35.04.07.2001	Kedoyo	DESA	66254
725	54	35.04.07.2002	Nglutung	DESA	66254
726	54	35.04.07.2003	Talang	DESA	66254
727	54	35.04.07.2004	Krosok	DESA	66254
728	54	35.04.07.2005	Dono	DESA	66254
729	54	35.04.07.2006	Tugu	DESA	66254
730	54	35.04.07.2007	Picisan	DESA	66254
731	54	35.04.07.2008	Nyawangan	DESA	66254
732	54	35.04.07.2009	Sendang	DESA	66254
733	54	35.04.07.2010	Nglurup	DESA	66254
734	54	35.04.07.2011	Geger	DESA	66254
735	55	35.04.08.2001	Bungur	DESA	66253
736	55	35.04.08.2002	Babadan	DESA	66253
737	55	35.04.08.2003	Sukowiyono	DESA	66253
738	55	35.04.08.2004	Sembon	DESA	66253
739	55	35.04.08.2005	Sukowidodo	DESA	66253
740	55	35.04.08.2006	Tanjungsari	DESA	66253
741	55	35.04.08.2007	Gedangan	DESA	66253
742	55	35.04.08.2008	Sukodono	DESA	66253
743	55	35.04.08.2009	Karangrejo	DESA	66253
744	55	35.04.08.2010	Sukorejo	DESA	66253
745	55	35.04.08.2011	Punjul	DESA	66253
746	55	35.04.08.2012	Jeli	DESA	66253
747	55	35.04.08.2013	Tulungrejo	DESA	66253
748	56	35.04.09.2001	Kendal	DESA	66263
749	56	35.04.09.2002	Tawing	DESA	66263
750	56	35.04.09.2003	Gondosuli	DESA	66263
751	56	35.04.09.2004	Dukuh	DESA	66263
752	56	35.04.09.2005	Sepatan	DESA	66263
753	56	35.04.09.2006	Macanbang	DESA	66263
754	56	35.04.09.2007	Kiping	DESA	66263
755	56	35.04.09.2008	Rejosari	DESA	66263
756	56	35.04.09.2009	Bendo	DESA	66263
757	56	35.04.09.2010	Ngrendeng	DESA	66263
758	56	35.04.09.2011	Gondang	DESA	66263
759	56	35.04.09.2012	Bendungan	DESA	66263
760	56	35.04.09.2013	Notorejo	DESA	66263
761	56	35.04.09.2014	Sidem	DESA	66263
762	56	35.04.09.2015	Sidomulyo	DESA	66263
763	56	35.04.09.2016	Blendis	DESA	66263
764	56	35.04.09.2017	Mojoarum	DESA	66263
765	56	35.04.09.2018	Tiudan	DESA	66263
766	56	35.04.09.2019	Jarakan	DESA	66263
767	56	35.04.09.2020	Wonokromo	DESA	66263
768	57	35.04.10.2001	Sambidoplang	DESA	66291
769	57	35.04.10.2002	Wates	DESA	66291
770	57	35.04.10.2003	Mirigambar	DESA	66291
771	57	35.04.10.2004	Trenceng	DESA	66291
772	57	35.04.10.2005	Bendilwungu	DESA	66291
773	57	35.04.10.2006	Sambijajar	DESA	66291
774	57	35.04.10.2007	Podorejo	DESA	66291
775	57	35.04.10.2008	Doroampel	DESA	66291
776	57	35.04.10.2009	Junjung	DESA	66291
777	57	35.04.10.2010	Tambakrejo	DESA	66291
778	57	35.04.10.2011	Wonorejo	DESA	66291
779	57	35.04.10.2012	Bendiljati Kulon	DESA	66291
780	57	35.04.10.2013	Bendiljati Wetan	DESA	66291
781	57	35.04.10.2014	Sumberdadi	DESA	66291
782	57	35.04.10.2015	Jabalsari	DESA	66291
783	57	35.04.10.2016	Sambirobyong	DESA	66291
784	57	35.04.10.2017	Bukur	DESA	66291
785	58	35.04.11.2001	Karangsono	DESA	66292
786	58	35.04.11.2002	Samir	DESA	66292
787	58	35.04.11.2003	Kacangan	DESA	66292
788	58	35.04.11.2004	Selorejo	DESA	66292
789	58	35.04.11.2005	Balesono	DESA	66292
790	58	35.04.11.2006	Pandansari	DESA	66292
791	58	35.04.11.2007	Sumberingin Kulon	DESA	66292
792	58	35.04.11.2008	Sumberingin Kidul	DESA	66292
793	58	35.04.11.2009	Kaliwungu	DESA	66292
794	58	35.04.11.2010	Sumberejo Wetan	DESA	66292
795	58	35.04.11.2011	Ngunut	DESA	66292
796	58	35.04.11.2012	Kalangan	DESA	66292
797	58	35.04.11.2013	Gilang	DESA	66292
798	58	35.04.11.2014	Sumberejo Kulon	DESA	66292
799	58	35.04.11.2015	Purworejo	DESA	66292
800	58	35.04.11.2016	Kromasan	DESA	66292
801	58	35.04.11.2017	Pulosari	DESA	66292
802	58	35.04.11.2018	Pulotondo	DESA	66292
803	59	35.04.12.2001	Pucanglaban	DESA	66284
804	59	35.04.12.2002	Kalidawe	DESA	66284
805	59	35.04.12.2003	Panggungkalak	DESA	66284
806	59	35.04.12.2004	Kaligentong	DESA	66284
807	59	35.04.12.2005	Sumberbendo	DESA	66284
808	59	35.04.12.2006	Manding	DESA	66284
809	59	35.04.12.2007	Panggunguni	DESA	66284
810	59	35.04.12.2008	Sumberdadap	DESA	66284
811	59	35.04.12.2009	Demuk	DESA	66284
812	60	35.04.13.2001	Tenggur	DESA	66293
813	60	35.04.13.2002	Panjerejo	DESA	66293
814	60	35.04.13.2003	Karangsari	DESA	66293
815	60	35.04.13.2004	Tugu	DESA	66293
816	60	35.04.13.2005	Sukorejo Wetan	DESA	66293
817	60	35.04.13.2006	Jatidowo	DESA	66293
818	60	35.04.13.2007	Banjarejo	DESA	66293
819	60	35.04.13.2008	Tanen	DESA	66293
820	60	35.04.13.2009	Sumberagung	DESA	66293
821	60	35.04.13.2010	Blimbing	DESA	66293
822	60	35.04.13.2011	Rejotangan	DESA	66293
823	60	35.04.13.2012	Pakisrejo	DESA	66293
824	60	35.04.13.2013	Tegalrejo	DESA	66293
825	60	35.04.13.2014	Ariyojeding	DESA	66293
826	60	35.04.13.2015	Tenggong	DESA	66293
827	60	35.04.13.2016	Buntaran	DESA	66293
828	61	35.04.14.2001	Kalibatur	DESA	66281
829	61	35.04.14.2002	Rejosari	DESA	66281
830	61	35.04.14.2003	Sukorejo Kulon	DESA	66281
831	61	35.04.14.2004	Kalidawir	DESA	66281
832	61	35.04.14.2005	Karangtalun	DESA	66281
833	61	35.04.14.2006	Banyuurip	DESA	66281
834	61	35.04.14.2007	Winong	DESA	66281
835	61	35.04.14.2008	Joho	DESA	66281
836	61	35.04.14.2009	Pakisaji	DESA	66281
837	61	35.04.14.2010	Jabon	DESA	66281
838	61	35.04.14.2011	Tunggangri	DESA	66281
839	61	35.04.14.2012	Salakkembang	DESA	66281
840	61	35.04.14.2013	Ngubalan	DESA	66281
841	61	35.04.14.2014	Domasan	DESA	66281
842	61	35.04.14.2015	Tanjung	DESA	66281
843	61	35.04.14.2016	Betak	DESA	66281
844	61	35.04.14.2017	Pagersari	DESA	66281
845	62	35.04.15.2001	Besole	DESA	66275
846	62	35.04.15.2002	Tanggulwelahan	DESA	66275
847	62	35.04.15.2003	Besuki	DESA	66275
848	62	35.04.15.2004	Keboireng	DESA	66275
849	62	35.04.15.2005	Tanggulturus	DESA	66275
850	62	35.04.15.2006	Sedayugunung	DESA	66275
851	62	35.04.15.2007	Tanggulkundung	DESA	66275
852	62	35.04.15.2008	Wateskroyo	DESA	66275
853	62	35.04.15.2009	Siyotobagus	DESA	66275
854	62	35.04.15.2010	Tulungrejo	DESA	66275
855	63	35.04.16.2001	Ngentrong	DESA	66272
856	63	35.04.16.2002	Gedangan	DESA	66272
857	63	35.04.16.2003	Sawo	DESA	66272
858	63	35.04.16.2004	Gamping	DESA	66272
859	63	35.04.16.2005	Campurdarat	DESA	66272
860	63	35.04.16.2006	Wates	DESA	66272
861	63	35.04.16.2007	Pelem	DESA	66272
862	63	35.04.16.2008	Pojok	DESA	66272
863	63	35.04.16.2009	Tanggung	DESA	66272
864	64	35.04.17.2001	Nglampir	DESA	66274
865	64	35.04.17.2002	Talun Kulon	DESA	66274
866	64	35.04.17.2003	Bantengan	DESA	66274
867	64	35.04.17.2004	Kedungwilut	DESA	66274
868	64	35.04.17.2005	Suwaru	DESA	66274
869	64	35.04.17.2006	Ngunggahan	DESA	66274
870	64	35.04.17.2007	Suruhan Kidul	DESA	66274
871	64	35.04.17.2008	Bandung	DESA	66274
872	64	35.04.17.2009	Mergayu	DESA	66274
873	64	35.04.17.2010	Sebalor	DESA	66274
874	64	35.04.17.2011	Sukoharjo	DESA	66274
875	64	35.04.17.2012	Soko	DESA	66274
876	64	35.04.17.2013	Singgit	DESA	66274
877	64	35.04.17.2014	Ngepeh	DESA	66274
878	64	35.04.17.2015	Suruhan Lor	DESA	66274
879	64	35.04.17.2016	Bulus	DESA	66274
880	64	35.04.17.2017	Kesambi	DESA	66274
881	64	35.04.17.2018	Gandong	DESA	66274
882	65	35.04.18.2001	Sambitan	DESA	66273
883	65	35.04.18.2002	Bono	DESA	66273
884	65	35.04.18.2003	Sukoanyar	DESA	66273
885	65	35.04.18.2004	Duwet	DESA	66273
886	65	35.04.18.2005	Tamban	DESA	66273
887	65	35.04.18.2006	Ngebong	DESA	66273
888	65	35.04.18.2007	Sodo	DESA	66273
889	65	35.04.18.2008	Gombang	DESA	66273
890	65	35.04.18.2009	Pakel	DESA	66273
891	65	35.04.18.2010	Suwaluh	DESA	66273
892	65	35.04.18.2011	Pecuk	DESA	66273
893	65	35.04.18.2012	Bangunmulyo	DESA	66273
894	65	35.04.18.2013	Kasreman	DESA	66273
895	65	35.04.18.2014	Sanan	DESA	66273
896	65	35.04.18.2015	Bangunjaya	DESA	66273
897	65	35.04.18.2016	Ngrance	DESA	66273
898	65	35.04.18.2017	Gebang	DESA	66273
899	65	35.04.18.2018	Gesikan	DESA	66273
900	65	35.04.18.2019	Gempolan	DESA	66273
901	66	35.04.19.2001	Kresikan	DESA	66283
902	66	35.04.19.2002	Jengglungharjo	DESA	66283
903	66	35.04.19.2003	Ngrejo	DESA	66283
904	66	35.04.19.2004	Tanggunggunung	DESA	66283
905	66	35.04.19.2005	Ngepoh	DESA	66283
906	66	35.04.19.2006	Tenggarejo	DESA	66283
907	66	35.04.19.2007	Pakisrejo	DESA	66283
908	67	35.05.01.2001	Jaten	DESA	66155
909	67	35.05.01.2002	Salam	DESA	66155
910	67	35.05.01.2003	Rejosari	DESA	66155
911	67	35.05.01.2004	Kaliboto	DESA	66155
912	67	35.05.01.2005	Wonodadi	DESA	66155
913	67	35.05.01.2006	Tawangrejo	DESA	66155
914	67	35.05.01.2007	Kebonagung	DESA	66155
915	67	35.05.01.2008	Pikatan	DESA	66155
916	67	35.05.01.2009	Gandekan	DESA	66155
917	67	35.05.01.2010	Kunir	DESA	66155
918	67	35.05.01.2011	Kolomayan	DESA	66155
919	68	35.05.02.2001	Jati	DESA	66154
920	68	35.05.02.2002	Temenggungan	DESA	66154
921	68	35.05.02.2003	Besuki	DESA	66154
922	68	35.05.02.2004	Tunjung	DESA	66154
923	68	35.05.02.2005	Bakung	DESA	66154
924	68	35.05.02.2006	Mangunan	DESA	66154
925	68	35.05.02.2007	Karanggondang	DESA	66154
926	68	35.05.02.2008	Ringinanom	DESA	66154
927	68	35.05.02.2009	Sukorejo	DESA	66154
928	68	35.05.02.2010	Slemanan	DESA	66154
929	68	35.05.02.2011	Sumbersari	DESA	66154
930	68	35.05.02.2012	Bendorejo	DESA	66154
931	69	35.05.03.1004	Togogan	KELURAHAN	66152
932	69	35.05.03.1007	Srengat	KELURAHAN	66152
933	69	35.05.03.1009	Dandong	KELURAHAN	66152
934	69	35.05.03.1010	Kauman	KELURAHAN	66152
935	69	35.05.03.2001	Karanggayam	DESA	66152
936	69	35.05.03.2002	Dermojayan	DESA	66152
937	69	35.05.03.2003	Kerjen	DESA	66152
938	69	35.05.03.2005	Pakisrejo	DESA	66152
939	69	35.05.03.2006	Purwokerto	DESA	66152
940	69	35.05.03.2008	Wonorejo	DESA	66152
941	69	35.05.03.2011	Maron	DESA	66152
942	69	35.05.03.2012	Bagelenan	DESA	66152
943	69	35.05.03.2013	Kandangan	DESA	66152
944	69	35.05.03.2014	Kendalrejo	DESA	66152
945	69	35.05.03.2015	Selokajang	DESA	66152
946	69	35.05.03.2016	Ngaglik	DESA	66152
947	70	35.05.04.1011	Kademangan	KELURAHAN	66161
948	70	35.05.04.2001	Panggungduwet	DESA	66161
949	70	35.05.04.2002	Maron	DESA	66161
950	70	35.05.04.2003	Pakisaji	DESA	66161
951	70	35.05.04.2004	Kebonsari	DESA	66161
952	70	35.05.04.2005	Bendosari	DESA	66161
953	70	35.05.04.2006	Sumberjo	DESA	66161
954	70	35.05.04.2007	Suruhwadang	DESA	66161
955	70	35.05.04.2008	Plumpungrejo	DESA	66161
956	70	35.05.04.2009	Jimbe	DESA	66161
957	70	35.05.04.2010	Dawuhan	DESA	66161
958	70	35.05.04.2012	Sumberjati	DESA	66161
959	70	35.05.04.2013	Rejowinangun	DESA	66161
960	70	35.05.04.2014	Plosorejo	DESA	66161
961	70	35.05.04.2015	Darungan	DESA	66161
962	71	35.05.05.2001	Pulerejo	DESA	66163
963	71	35.05.05.2002	Tumpakoyot	DESA	66163
964	71	35.05.05.2003	Plandirejo	DESA	66163
965	71	35.05.05.2004	Sumberdadi	DESA	66163
966	71	35.05.05.2005	Bakung	DESA	66163
967	71	35.05.05.2006	Ngrejo	DESA	66163
968	71	35.05.05.2007	Bululawang	DESA	66163
969	71	35.05.05.2008	Kedungbanteng	DESA	66163
970	71	35.05.05.2009	Sidomulyo	DESA	66163
971	71	35.05.05.2010	Lorejo	DESA	66163
972	71	35.05.05.2011	Tumpakkepuh	DESA	66163
973	72	35.05.06.2001	Dadaplangu	DESA	66153
974	72	35.05.06.2002	Langon	DESA	66153
975	72	35.05.06.2003	Gembongan	DESA	66153
976	72	35.05.06.2004	Ringinanyar	DESA	66153
977	72	35.05.06.2005	Kebonduren	DESA	66153
978	72	35.05.06.2006	Bacem	DESA	66153
979	72	35.05.06.2007	Ponggok	DESA	66153
980	72	35.05.06.2008	Pojok	DESA	66153
981	72	35.05.06.2009	Kawedusan	DESA	66153
982	72	35.05.06.2010	Jatilengger	DESA	66153
983	72	35.05.06.2011	Bendo	DESA	66153
984	72	35.05.06.2012	Sidorejo	DESA	66153
985	72	35.05.06.2013	Maliran	DESA	66153
986	72	35.05.06.2014	Candirejo	DESA	66153
987	72	35.05.06.2015	Karangbendo	DESA	66153
988	73	35.05.07.2001	Kalipucung	DESA	66151
989	73	35.05.07.2002	Bendosari	DESA	66151
990	73	35.05.07.2003	Sumber	DESA	66151
991	73	35.05.07.2004	Sanankulon	DESA	66151
992	73	35.05.07.2005	Sumberingin	DESA	66151
993	73	35.05.07.2006	Purworejo	DESA	66151
994	73	35.05.07.2007	Bendowulung	DESA	66151
995	73	35.05.07.2008	Tuliskriyo	DESA	66151
996	73	35.05.07.2009	Sumberjo	DESA	66151
997	73	35.05.07.2010	Gledug	DESA	66151
998	73	35.05.07.2011	Jeding	DESA	66151
999	73	35.05.07.2012	Plosoarang	DESA	66151
1000	74	35.05.08.2001	Pasiraman	DESA	66173
1001	74	35.05.08.2002	Kaligrenjeng	DESA	66173
1002	74	35.05.08.2003	Tambakrejo	DESA	66173
1003	74	35.05.08.2004	Sumberboto	DESA	66173
1004	74	35.05.08.2005	Gununggede	DESA	66173
1005	74	35.05.08.2006	Wonotirto	DESA	66173
1006	74	35.05.08.2007	Ngeni	DESA	66173
1007	74	35.05.08.2008	Ngadipuro	DESA	66173
1008	75	35.05.09.1009	Nglegok	KELURAHAN	66181
1009	75	35.05.09.2001	Sumberasri	DESA	66181
1010	75	35.05.09.2002	Kedawung	DESA	66181
1011	75	35.05.09.2003	Ngoran	DESA	66181
1012	75	35.05.09.2004	Dayu	DESA	66181
1013	75	35.05.09.2005	Bangsri	DESA	66181
1014	75	35.05.09.2006	Kemloko	DESA	66181
1015	75	35.05.09.2007	Penataran	DESA	66181
1016	75	35.05.09.2008	Krenceng	DESA	66181
1017	75	35.05.09.2010	Jiwut	DESA	66181
1018	75	35.05.09.2011	Modangan	DESA	66181
1019	76	35.05.10.1008	Kanigoro	KELURAHAN	66171
1020	76	35.05.10.1010	Satreyan	KELURAHAN	66171
1021	76	35.05.10.2001	Minggirsari	DESA	66171
1022	76	35.05.10.2002	Jatinom	DESA	66171
1023	76	35.05.10.2003	Gogodeso	DESA	66171
1024	76	35.05.10.2004	Gaprang	DESA	66171
1025	76	35.05.10.2005	Papungan	DESA	66171
1026	76	35.05.10.2006	Tlogo	DESA	66171
1027	76	35.05.10.2007	Karangsono	DESA	66171
1028	76	35.05.10.2009	Banggle	DESA	66171
1029	76	35.05.10.2011	Sawentar	DESA	66171
1030	76	35.05.10.2012	Kuningan	DESA	66171
1031	77	35.05.11.1002	Sumberdiren	KELURAHAN	66181
1032	77	35.05.11.1003	Tawangsari	KELURAHAN	66181
1033	77	35.05.11.1004	Garum	KELURAHAN	66181
1034	77	35.05.11.1006	Bence	KELURAHAN	66181
1035	77	35.05.11.2001	Pojok	DESA	66181
1036	77	35.05.11.2005	Tingal	DESA	66181
1037	77	35.05.11.2007	Slorok	DESA	66181
1038	77	35.05.11.2008	Sidodadi	DESA	66181
1039	77	35.05.11.2009	Karangrejo	DESA	66181
1040	78	35.05.12.1002	Kedungbunder	KELURAHAN	66172
1041	78	35.05.12.1003	Kembangarum	KELURAHAN	66172
1042	78	35.05.12.1004	Kalipang	KELURAHAN	66172
1043	78	35.05.12.1005	Sutojayan	KELURAHAN	66172
1044	78	35.05.12.1006	Jingglong	KELURAHAN	66172
1045	78	35.05.12.1007	Sukorejo	KELURAHAN	66172
1046	78	35.05.12.1008	Jegu	KELURAHAN	66172
1047	78	35.05.12.2001	Pandanarum	DESA	66172
1048	78	35.05.12.2009	Bacem	DESA	66172
1049	78	35.05.12.2010	Sumberjo	DESA	66172
1050	78	35.05.12.2011	Kaulon	DESA	66172
1051	79	35.05.13.2001	Serang	DESA	66174
1052	79	35.05.13.2002	Kalitengah	DESA	66174
1053	79	35.05.13.2003	Margomulyo	DESA	66174
1054	79	35.05.13.2004	Panggungrejo	DESA	66174
1055	79	35.05.13.2005	Sumbersih	DESA	66174
1056	79	35.05.13.2006	Kaligambir	DESA	66174
1057	79	35.05.13.2007	Bumiayu	DESA	66174
1058	79	35.05.13.2008	Panggungasri	DESA	66174
1059	79	35.05.13.2009	Sumberagung	DESA	66174
1060	79	35.05.13.2010	Balerejo	DESA	66174
1061	80	35.05.14.1008	Talun	KELURAHAN	66183
1062	80	35.05.14.1009	Kamulan	KELURAHAN	66183
1063	80	35.05.14.1013	Bajang	KELURAHAN	66183
1064	80	35.05.14.1014	Kaweron	KELURAHAN	66183
1065	80	35.05.14.2001	Tumpang	DESA	66183
1066	80	35.05.14.2002	Kendalrejo	DESA	66183
1067	80	35.05.14.2003	Pasirharjo	DESA	66183
1068	80	35.05.14.2004	Jeblog	DESA	66183
1069	80	35.05.14.2005	Jabung	DESA	66183
1070	80	35.05.14.2006	Bendosewu	DESA	66183
1071	80	35.05.14.2007	Wonorejo	DESA	66183
1072	80	35.05.14.2010	Duren	DESA	66183
1073	80	35.05.14.2011	Sragi	DESA	66183
1074	80	35.05.14.2012	Jajar	DESA	66183
1075	81	35.05.15.2001	Sumberagung	DESA	66187
1076	81	35.05.15.2002	Gadungan	DESA	66187
1077	81	35.05.15.2003	Kotes	DESA	66187
1078	81	35.05.15.2004	Sukosewu	DESA	66187
1079	81	35.05.15.2005	Gondang	DESA	66187
1080	81	35.05.15.2006	Tambakan	DESA	66187
1081	81	35.05.15.2007	Gandusari	DESA	66187
1082	81	35.05.15.2008	Butun	DESA	66187
1083	81	35.05.15.2009	Ngaringan	DESA	66187
1084	81	35.05.15.2010	Soso	DESA	66187
1085	81	35.05.15.2011	Slumbung	DESA	66187
1086	81	35.05.15.2012	Semen	DESA	66187
1087	81	35.05.15.2013	Tulungrejo	DESA	66187
1088	81	35.05.15.2014	Krisik	DESA	66187
1089	82	35.05.16.2001	Kedungwungu	DESA	66193
1090	82	35.05.16.2002	Salamrejo	DESA	66193
1091	82	35.05.16.2003	Sumberkembar	DESA	66193
1092	82	35.05.16.2004	Binangun	DESA	66193
1093	82	35.05.16.2005	Rejoso	DESA	66193
1094	82	35.05.16.2006	Ngembul	DESA	66193
1095	82	35.05.16.2007	Sambigede	DESA	66193
1096	82	35.05.16.2008	Tawangrejo	DESA	66193
1097	82	35.05.16.2009	Umbuldamar	DESA	66193
1098	82	35.05.16.2010	Ngadri	DESA	66193
1099	82	35.05.16.2011	Birowo	DESA	66193
1100	82	35.05.16.2012	Sukorame	DESA	66193
1101	83	35.05.17.1001	Beru	KELURAHAN	66184
1102	83	35.05.17.1002	Babadan	KELURAHAN	66184
1103	83	35.05.17.1003	Tangkil	KELURAHAN	66184
1104	83	35.05.17.1004	Wlingi	KELURAHAN	66184
1105	83	35.05.17.1006	Klemunan	KELURAHAN	66184
1106	83	35.05.17.2005	Tembalang	DESA	66184
1107	83	35.05.17.2007	Ngadirenggo	DESA	66184
1108	83	35.05.17.2008	Tegalasri	DESA	66184
1109	83	35.05.17.2009	Balerejo	DESA	66184
1110	84	35.05.18.2001	Slorok	DESA	66186
1111	84	35.05.18.2002	Suru	DESA	66186
1112	84	35.05.18.2003	Plumbangan	DESA	66186
1113	84	35.05.18.2004	Sumberurip	DESA	66186
1114	84	35.05.18.2005	Genengan	DESA	66186
1115	84	35.05.18.2006	Doko	DESA	66186
1116	84	35.05.18.2007	Jambepawon	DESA	66186
1117	84	35.05.18.2008	Sidorejo	DESA	66186
1118	84	35.05.18.2009	Resapombo	DESA	66186
1119	84	35.05.18.2010	Kalimanis	DESA	66186
1120	85	35.05.19.2001	Siraman	DESA	66191
1121	85	35.05.19.2002	Kesamben	DESA	66191
1122	85	35.05.19.2003	Jugo	DESA	66191
1123	85	35.05.19.2004	Pagerwojo	DESA	66191
1124	85	35.05.19.2005	Pagergunung	DESA	66191
1125	85	35.05.19.2006	Tepas	DESA	66191
1126	85	35.05.19.2007	Kemirigede	DESA	66191
1127	85	35.05.19.2008	Tapakrejo	DESA	66191
1128	85	35.05.19.2009	Bumirejo	DESA	66191
1129	85	35.05.19.2010	Sukoanyar	DESA	66191
1130	86	35.05.20.2001	Purworejo	DESA	66194
1131	86	35.05.20.2002	Tulungrejo	DESA	66194
1132	86	35.05.20.2003	Sumberarum	DESA	66194
1133	86	35.05.20.2004	Ringinrejo	DESA	66194
1134	86	35.05.20.2005	Mojorejo	DESA	66194
1135	86	35.05.20.2006	Sukorejo	DESA	66194
1136	86	35.05.20.2007	Wates	DESA	66194
1137	86	35.05.20.2008	Tugurejo	DESA	66194
1138	87	35.05.21.2001	Banjarsari	DESA	66192
1139	87	35.05.21.2002	Pohgajih	DESA	66192
1140	87	35.05.21.2003	Selorejo	DESA	66192
1141	87	35.05.21.2004	Sumberagung	DESA	66192
1142	87	35.05.21.2005	Ngrendeng	DESA	66192
1143	87	35.05.21.2006	Sidomulyo	DESA	66192
1144	87	35.05.21.2007	Ampelgading	DESA	66192
1145	87	35.05.21.2008	Olak Alen	DESA	66192
1146	87	35.05.21.2009	Boro	DESA	66192
1147	87	35.05.21.2010	Ngreco	DESA	66192
1148	88	35.05.22.2001	Mandesan	DESA	66184
1149	88	35.05.22.2002	Jatitengah	DESA	66184
1150	88	35.05.22.2003	Jambewangi	DESA	66184
1151	88	35.05.22.2004	Selopuro	DESA	66184
1152	88	35.05.22.2005	Tegalrejo	DESA	66184
1153	88	35.05.22.2006	Ploso	DESA	66184
1154	88	35.05.22.2007	Popoh	DESA	66184
1155	88	35.05.22.2008	Mronjo	DESA	66184
1156	89	35.06.01.2001	Bulu	DESA	64161
1157	89	35.06.01.2002	Sidomulyo	DESA	64161
1158	89	35.06.01.2003	Puhrubuh	DESA	64161
1159	89	35.06.01.2004	Selopanggung	DESA	64161
1160	89	35.06.01.2005	Kanyoran	DESA	64161
1161	89	35.06.01.2006	Puhsarang	DESA	64161
1162	89	35.06.01.2007	Bobang	DESA	64161
1163	89	35.06.01.2008	Semen	DESA	64161
1164	89	35.06.01.2009	Titik	DESA	64161
1165	89	35.06.01.2010	Kedak	DESA	64161
1166	89	35.06.01.2011	Pagung	DESA	64161
1167	89	35.06.01.2012	Joho	DESA	64161
1168	90	35.06.02.2001	Jugo	DESA	64162
1169	90	35.06.02.2002	Blimbing	DESA	64162
1170	90	35.06.02.2003	Pamongan	DESA	64162
1171	90	35.06.02.2004	Petungroto	DESA	64162
1172	90	35.06.02.2005	Ngetrep	DESA	64162
1173	90	35.06.02.2006	Ponggok	DESA	64162
1174	90	35.06.02.2007	Ngadi	DESA	64162
1175	90	35.06.02.2008	Kranding	DESA	64162
1176	90	35.06.02.2009	Maesan	DESA	64162
1177	90	35.06.02.2010	Kedawung	DESA	64162
1178	90	35.06.02.2011	Ploso	DESA	64162
1179	90	35.06.02.2012	Kraton	DESA	64162
1180	90	35.06.02.2013	Tambibendo	DESA	64162
1181	90	35.06.02.2014	Mojo	DESA	64162
1182	90	35.06.02.2015	Mlati	DESA	64162
1183	90	35.06.02.2016	Surat	DESA	64162
1184	90	35.06.02.2017	Sukoanyar	DESA	64162
1185	90	35.06.02.2018	Keniten	DESA	64162
1186	90	35.06.02.2019	Mondo	DESA	64162
1187	90	35.06.02.2020	Petok	DESA	64162
1188	91	35.06.03.2001	Setonorejo	DESA	64172
1189	91	35.06.03.2002	Pelas	DESA	64172
1190	91	35.06.03.2003	Bleber	DESA	64172
1191	91	35.06.03.2004	Butuh	DESA	64172
1192	91	35.06.03.2005	Jabang	DESA	64172
1193	91	35.06.03.2006	Mojosari	DESA	64172
1194	91	35.06.03.2007	Rejomulyo	DESA	64172
1195	91	35.06.03.2008	Karangtalun	DESA	64172
1196	91	35.06.03.2009	Nyawangan	DESA	64172
1197	91	35.06.03.2010	Purwodadi	DESA	64172
1198	91	35.06.03.2011	Kras	DESA	64172
1199	91	35.06.03.2012	Bendosari	DESA	64172
1200	91	35.06.03.2013	Kanigoro	DESA	64172
1201	91	35.06.03.2014	Krandang	DESA	64172
1202	91	35.06.03.2015	Banjaranyar	DESA	64172
1203	91	35.06.03.2016	Jambean	DESA	64172
1204	92	35.06.04.2001	Tales	DESA	64171
1205	92	35.06.04.2002	Seketi	DESA	64171
1206	92	35.06.04.2003	Banggle	DESA	64171
1207	92	35.06.04.2004	Branggahan	DESA	64171
1208	92	35.06.04.2005	Slumbung	DESA	64171
1209	92	35.06.04.2006	Dukuh	DESA	64171
1210	92	35.06.04.2007	Purwokerto	DESA	64171
1211	92	35.06.04.2008	Ngadiluwih	DESA	64171
1212	92	35.06.04.2009	Badal	DESA	64171
1213	92	35.06.04.2010	Badal Pandean	DESA	64171
1214	92	35.06.04.2011	Rembang	DESA	64171
1215	92	35.06.04.2012	Rembangkepuh	DESA	64171
1216	92	35.06.04.2013	Bedug	DESA	64171
1217	92	35.06.04.2014	Mangunrejo	DESA	64171
1218	92	35.06.04.2015	Banjarejo	DESA	64171
1219	92	35.06.04.2016	Wonorejo	DESA	64171
1220	93	35.06.05.2001	Sumberejo	DESA	64173
1221	93	35.06.05.2002	Selosari	DESA	64173
1222	93	35.06.05.2003	Karangrejo	DESA	64173
1223	93	35.06.05.2004	Kandat	DESA	64173
1224	93	35.06.05.2005	Cendono	DESA	64173
1225	93	35.06.05.2006	Ringinsari	DESA	64173
1226	93	35.06.05.2007	Tegalan	DESA	64173
1227	93	35.06.05.2008	Ngletih	DESA	64137
1228	93	35.06.05.2009	Purworejo	DESA	64173
1229	93	35.06.05.2010	Pule	DESA	64173
1230	93	35.06.05.2011	Blabak	DESA	64173
1231	93	35.06.05.2012	Ngreco	DESA	64173
1232	94	35.06.06.2001	Duwet	DESA	64174
1233	94	35.06.06.2002	Pojok	DESA	64174
1234	94	35.06.06.2003	Segaran	DESA	64174
1235	94	35.06.06.2004	Gadungan	DESA	64174
1236	94	35.06.06.2005	Wates	DESA	64174
1237	94	35.06.06.2006	Tawang	DESA	64174
1238	94	35.06.06.2007	Jajar	DESA	64174
1239	94	35.06.06.2008	Tunge	DESA	64174
1240	94	35.06.06.2009	Tempurejo	DESA	64174
1241	94	35.06.06.2010	Plaosan	DESA	64174
1242	94	35.06.06.2011	Karanganyar	DESA	64174
1243	94	35.06.06.2012	Wonorejo	DESA	64174
1244	94	35.06.06.2013	Pagu	DESA	64174
1245	94	35.06.06.2014	Joho	DESA	64174
1246	94	35.06.06.2015	Silir	DESA	64174
1247	94	35.06.06.2016	Sumberagung	DESA	64174
1248	94	35.06.06.2017	Sidomulyo	DESA	64174
1249	94	35.06.06.2018	Janti	DESA	64174
1250	95	35.06.07.2001	Sempu	DESA	64291
1251	95	35.06.07.2002	Pandantoyo	DESA	64291
1252	95	35.06.07.2003	Margourip	DESA	64291
1253	95	35.06.07.2004	Bedali	DESA	64291
1254	95	35.06.07.2005	Kunjang	DESA	64156
1255	95	35.06.07.2006	Manggis	DESA	64291
1256	95	35.06.07.2007	Ngancar	DESA	64291
1257	95	35.06.07.2008	Sugihwaras	DESA	64291
1258	95	35.06.07.2009	Babadan	DESA	64291
1259	95	35.06.07.2010	Jagul	DESA	64291
1260	96	35.06.08.2001	Puncu	DESA	64292
1261	96	35.06.08.2002	Asmorobangun	DESA	64292
1262	96	35.06.08.2003	Manggis	DESA	64292
1263	96	35.06.08.2004	Sidomulyo	DESA	64292
1264	96	35.06.08.2005	Watugede	DESA	64292
1265	96	35.06.08.2006	Gadungan	DESA	64292
1266	96	35.06.08.2007	Wonorejo	DESA	64292
1267	96	35.06.08.2008	Satak	DESA	64292
1268	97	35.06.09.2001	Gondang	DESA	64175
1269	97	35.06.09.2002	Kayunan	DESA	64175
1270	97	35.06.09.2003	Panjer	DESA	64175
1271	97	35.06.09.2004	Jarak	DESA	64175
1272	97	35.06.09.2005	Ploso Kidul	DESA	64175
1273	97	35.06.09.2006	Ploso Lor	DESA	64175
1274	97	35.06.09.2007	Brenggolo	DESA	64175
1275	97	35.06.09.2008	Donganti	DESA	64175
1276	97	35.06.09.2009	Kawedusan	DESA	64175
1277	97	35.06.09.2010	Klanderan	DESA	64175
1278	97	35.06.09.2011	Punjul	DESA	64175
1279	97	35.06.09.2012	Pranggang	DESA	64175
1280	97	35.06.09.2013	Sumberagung	DESA	64175
1281	97	35.06.09.2014	Wonorejo Trisulo	DESA	64175
1282	97	35.06.09.2015	Sepawon	DESA	64175
1283	98	35.06.10.2001	Nglumbang	DESA	64181
1284	98	35.06.10.2002	Blimbing	DESA	64181
1285	98	35.06.10.2003	Ngasem	DESA	64181
1286	98	35.06.10.2004	Bogem	DESA	64181
1287	98	35.06.10.2005	Kranggan	DESA	64181
1288	98	35.06.10.2006	Turus	DESA	64181
1289	98	35.06.10.2007	Gabru	DESA	64181
1290	98	35.06.10.2008	Wonojoyo	DESA	64181
1291	98	35.06.10.2009	Bangkok	DESA	64181
1292	98	35.06.10.2010	Gurah	DESA	64181
1293	98	35.06.10.2011	Banyuanyar	DESA	64181
1294	98	35.06.10.2012	Besuk	DESA	64181
1295	98	35.06.10.2013	Sumbercangkring	DESA	64181
1296	98	35.06.10.2014	Sukorejo	DESA	64181
1297	98	35.06.10.2015	Kerkep	DESA	64181
1298	98	35.06.10.2016	Gempolan	DESA	64181
1299	98	35.06.10.2017	Tambakrejo	DESA	64181
1300	98	35.06.10.2018	Tiru Kidul	DESA	64181
1301	98	35.06.10.2019	Tiru Lor	DESA	64181
1302	98	35.06.10.2020	Gayam	DESA	64113
1303	98	35.06.10.2021	Adan-adan	DESA	64181
1304	99	35.06.11.2001	Bulupasar	DESA	64184
1305	99	35.06.11.2002	Wonosari	DESA	64184
1306	99	35.06.11.2003	Kambingan	DESA	64184
1307	99	35.06.11.2004	Tanjung	DESA	64184
1308	99	35.06.11.2005	Wates	DESA	64184
1309	99	35.06.11.2006	Menang	DESA	64184
1310	99	35.06.11.2007	Tengger Kidul	DESA	64184
1311	99	35.06.11.2008	Semanding	DESA	64184
1312	99	35.06.11.2009	Sitimerto	DESA	64184
1313	99	35.06.11.2010	Pagu	DESA	64184
1314	99	35.06.11.2011	Bendo	DESA	64184
1315	99	35.06.11.2012	Semen	DESA	64184
1316	99	35.06.11.2016	Jagung	DESA	64184
1317	100	35.06.12.2010	Jongbiru	DESA	64182
1318	100	35.06.12.2011	Putih	DESA	64182
1319	100	35.06.12.2012	Sambirejo	DESA	64182
1320	100	35.06.12.2016	Kepuhrejo	DESA	64182
1321	100	35.06.12.2017	Kalibelo	DESA	64182
1322	100	35.06.12.2018	Plosorejo	DESA	64182
1323	100	35.06.12.2019	Turus	DESA	64182
1324	100	35.06.12.2020	Sambiresik	DESA	64182
1325	100	35.06.12.2021	Gampeng	DESA	64182
1326	100	35.06.12.2022	Ngebrak	DESA	64182
1327	100	35.06.12.2023	Wanengpaten	DESA	64182
1328	101	35.06.13.2001	Kalipang	DESA	64151
1329	101	35.06.13.2002	Grogol	DESA	64151
1330	101	35.06.13.2003	Cerme	DESA	64151
1331	101	35.06.13.2004	Wonoasri	DESA	64151
1332	101	35.06.13.2005	Sonorejo	DESA	64151
1333	101	35.06.13.2006	Datengan	DESA	64151
1334	101	35.06.13.2007	Sumberejo	DESA	64151
1335	101	35.06.13.2008	Gambyok	DESA	64151
1336	101	35.06.13.2009	Bakalan	DESA	64151
1337	102	35.06.14.2001	Purwotengah	DESA	64153
1338	102	35.06.14.2002	Kwaron	DESA	64153
1339	102	35.06.14.2003	Minggiran	DESA	64153
1340	102	35.06.14.2004	Pehkulon	DESA	64153
1341	102	35.06.14.2005	Pehwetan	DESA	64153
1342	102	35.06.14.2006	Dawuhan Kidul	DESA	64153
1343	102	35.06.14.2007	Janti	DESA	64153
1344	102	35.06.14.2008	Ngampel	DESA	64153
1345	102	35.06.14.2009	Kedungmalang	DESA	64153
1346	102	35.06.14.2010	Jambangan	DESA	64153
1347	102	35.06.14.2011	Maduretno	DESA	64153
1348	102	35.06.14.2012	Papar	DESA	64153
1349	102	35.06.14.2013	Tanon	DESA	64153
1350	102	35.06.14.2014	Srikaton	DESA	64153
1351	102	35.06.14.2015	Kepuh	DESA	64153
1352	102	35.06.14.2016	Sukomoro	DESA	64153
1353	102	35.06.14.2017	Puhjajar	DESA	64153
1354	103	35.06.15.2001	Jantok	DESA	64154
1355	103	35.06.15.2002	Pesing	DESA	64154
1356	103	35.06.15.2003	Mranggen	DESA	64154
1357	103	35.06.15.2004	Purwoasri	DESA	64154
1358	103	35.06.15.2005	Wonotengah	DESA	64154
1359	103	35.06.15.2006	Ketawang	DESA	64154
1360	103	35.06.15.2007	Belor	DESA	64154
1361	103	35.06.15.2008	Blawe	DESA	64154
1362	103	35.06.15.2009	Pandansari	DESA	64154
1363	103	35.06.15.2010	Purwodadi	DESA	64154
1364	103	35.06.15.2011	Bulu	DESA	64154
1365	103	35.06.15.2012	Tugu	DESA	64154
1366	103	35.06.15.2013	Sidomulyo	DESA	64154
1367	103	35.06.15.2014	Klampitan	DESA	64154
1368	103	35.06.15.2015	Woromarto	DESA	64154
1369	103	35.06.15.2016	Muneng	DESA	64154
1370	103	35.06.15.2017	Merjoyo	DESA	64154
1371	103	35.06.15.2018	Mekikis	DESA	64154
1372	103	35.06.15.2019	Karangpakis	DESA	64154
1373	103	35.06.15.2020	Dayu	DESA	64154
1374	103	35.06.15.2021	Dawuhan	DESA	64154
1375	103	35.06.15.2022	Kempleng	DESA	64154
1376	103	35.06.15.2023	Sumberjo	DESA	64154
1377	104	35.06.16.2001	Langenharjo	DESA	64155
1378	104	35.06.16.2002	Tegowangi	DESA	64155
1379	104	35.06.16.2003	Puhjarak	DESA	64155
1380	104	35.06.16.2004	Mejono	DESA	64155
1381	104	35.06.16.2005	Payaman	DESA	64155
1382	104	35.06.16.2006	Bogokidul	DESA	64155
1383	104	35.06.16.2007	Kayen Lor	DESA	64155
1384	104	35.06.16.2008	Wonokerto	DESA	64155
1385	104	35.06.16.2009	Ngino	DESA	64155
1386	104	35.06.16.2010	Sebet	DESA	64155
1387	104	35.06.16.2011	Banjarejo	DESA	64155
1388	104	35.06.16.2012	Sidowarek	DESA	64155
1389	104	35.06.16.2013	Ringinpitu	DESA	64155
1390	104	35.06.16.2014	Sukoharjo	DESA	64155
1391	104	35.06.16.2015	Mojoayu	DESA	64155
1392	104	35.06.16.2016	Plemahan	DESA	64155
1393	104	35.06.16.2017	Mojokerep	DESA	64155
1394	105	35.06.17.1009	Pare	KELURAHAN	64211
1395	105	35.06.17.2001	Sidorejo	DESA	64229
1396	105	35.06.17.2002	Sambirejo	DESA	64226
1397	105	35.06.17.2003	Gedangsewu	DESA	64214
1398	105	35.06.17.2004	Sumberbendo	DESA	64228
1399	105	35.06.17.2005	Darungan	DESA	64227
1400	105	35.06.17.2006	Bendo	DESA	64225
1401	105	35.06.17.2007	Pelem	DESA	64213
1402	105	35.06.17.2008	Tulungrejo	DESA	64212
1403	105	35.06.17.2010	Tertek	DESA	64215
1404	106	35.06.18.2001	Kebonrejo	DESA	64293
1405	106	35.06.18.2002	Kampungbaru	DESA	64293
1406	106	35.06.18.2003	Besowo	DESA	64293
1407	106	35.06.18.2004	Siman	DESA	64293
1408	106	35.06.18.2005	Brumbung	DESA	64293
1409	106	35.06.18.2006	Kepung	DESA	64293
1410	106	35.06.18.2007	Krenceng	DESA	64293
1411	106	35.06.18.2008	Kencong	DESA	64293
1412	106	35.06.18.2009	Keling	DESA	64293
1413	106	35.06.18.2010	Damarwulan	DESA	64293
1414	107	35.06.19.2001	Kemiri	DESA	64294
1415	107	35.06.19.2002	Klampisan	DESA	64294
1416	107	35.06.19.2003	Karangtengah	DESA	64294
1417	107	35.06.19.2004	Kasreman	DESA	64294
1418	107	35.06.19.2005	Jerukwangi	DESA	64294
1419	107	35.06.19.2006	Jerukgulung	DESA	64294
1420	107	35.06.19.2007	Jlumbang	DESA	64294
1421	107	35.06.19.2008	Bukur	DESA	64294
1422	107	35.06.19.2009	Kandangan	DESA	64294
1423	107	35.06.19.2010	Banaran	DESA	64294
1424	107	35.06.19.2011	Mlancu	DESA	64294
1425	107	35.06.19.2012	Medowo	DESA	64294
1426	108	35.06.20.2001	Kalirong	DESA	64152
1427	108	35.06.20.2002	Kaliboto	DESA	64152
1428	108	35.06.20.2003	Bulusari	DESA	64152
1429	108	35.06.20.2004	Tarokan	DESA	64152
1430	108	35.06.20.2005	Kedungsari	DESA	64152
1431	108	35.06.20.2006	Sumberduren	DESA	64152
1432	108	35.06.20.2007	Kerep	DESA	64152
1433	108	35.06.20.2008	Blimbing	DESA	64152
1434	108	35.06.20.2009	Jati	DESA	64152
1435	108	35.06.20.2010	Cengkok	DESA	64152
1436	109	35.06.21.2001	Kuwik	DESA	64156
1437	109	35.06.21.2002	Balongjeruk	DESA	64156
1438	109	35.06.21.2003	Kapas	DESA	64156
1439	109	35.06.21.2004	Klepek	DESA	64156
1440	109	35.06.21.2005	Kunjang	DESA	64156
1441	109	35.06.21.2006	Kapi	DESA	64156
1442	109	35.06.21.2007	Tengger Lor	DESA	64156
1443	109	35.06.21.2008	Wonorejo	DESA	64156
1444	109	35.06.21.2009	Dungus	DESA	64156
1445	109	35.06.21.2010	Juwet	DESA	64156
1446	109	35.06.21.2011	Pakis	DESA	64156
1447	109	35.06.21.2012	Parelor	DESA	64156
1448	110	35.06.22.2001	Banyakan	DESA	64157
1449	110	35.06.22.2002	Jatirejo	DESA	64157
1450	110	35.06.22.2003	Manyaran	DESA	64157
1451	110	35.06.22.2004	Tiron	DESA	64157
1452	110	35.06.22.2005	Parang	DESA	64157
1453	110	35.06.22.2006	Sendang	DESA	64157
1454	110	35.06.22.2007	Maron	DESA	64157
1455	110	35.06.22.2008	Ngablak	DESA	64157
1456	110	35.06.22.2009	Jabon	DESA	64157
1457	111	35.06.23.2001	Ringinrejo	DESA	64176
1458	111	35.06.23.2002	Batuaji	DESA	64176
1459	111	35.06.23.2003	Deyeng	DESA	64176
1460	111	35.06.23.2004	Dawung	DESA	64176
1461	111	35.06.23.2005	Purwodadi	DESA	64176
1462	111	35.06.23.2006	Sambi	DESA	64176
1463	111	35.06.23.2007	Susuhbango	DESA	64176
1464	111	35.06.23.2008	Selodono	DESA	64176
1465	111	35.06.23.2009	Nambakan	DESA	64176
1466	111	35.06.23.2010	Srikaton	DESA	64176
1467	111	35.06.23.2011	Jemekan	DESA	64176
1468	112	35.06.24.2001	Baye	DESA	64183
1469	112	35.06.24.2002	Bangsongan	DESA	64183
1470	112	35.06.24.2003	Senden	DESA	64183
1471	112	35.06.24.2004	Sambirobyong	DESA	64183
1472	112	35.06.24.2005	Mukuh	DESA	64183
1473	112	35.06.24.2006	Sukoharjo	DESA	64183
1474	112	35.06.24.2007	Jambu	DESA	64183
1475	112	35.06.24.2008	Sekaran	DESA	64183
1476	112	35.06.24.2009	Padangan	DESA	64183
1477	112	35.06.24.2010	Nanggungan	DESA	64183
1478	112	35.06.24.2011	Semambung	DESA	64183
1479	112	35.06.24.2012	Kayen Kidul	DESA	64183
1480	113	35.06.25.2001	Tugurejo	DESA	64181
1481	113	35.06.25.2002	Sumberejo	DESA	64181
1482	113	35.06.25.2003	Paron	DESA	64181
1483	113	35.06.25.2004	Gogorante	DESA	64181
1484	113	35.06.25.2005	Doko	DESA	64181
1485	113	35.06.25.2006	Sukorejo	DESA	64181
1486	113	35.06.25.2007	Ngasem	DESA	64181
1487	113	35.06.25.2008	Karangrejo	DESA	64181
1488	113	35.06.25.2009	Kwadungan	DESA	64181
1489	113	35.06.25.2010	Nambaan	DESA	64181
1490	113	35.06.25.2011	Toyoresmi	DESA	64181
1491	113	35.06.25.2012	Wonocatur	DESA	64181
1492	114	35.06.26.2001	Canggu	DESA	64217
1493	114	35.06.26.2002	Lamong	DESA	64216
1494	114	35.06.26.2003	Bringin	DESA	64224
1495	114	35.06.26.2004	Sekoto	DESA	64223
1496	114	35.06.26.2005	Tunglur	DESA	64222
1497	114	35.06.26.2006	Krecek	DESA	64218
1498	114	35.06.26.2007	Blaru	DESA	64219
1499	114	35.06.26.2008	Badas	DESA	64221
1500	115	35.07.01.2001	Tulungrejo	DESA	65167
1501	115	35.07.01.2002	Banjarejo	DESA	65167
1502	115	35.07.01.2003	Kedungsalam	DESA	65167
1503	115	35.07.01.2004	Tlogosari	DESA	65167
1504	115	35.07.01.2005	Tempursari	DESA	65167
1505	115	35.07.01.2006	Donomulyo	DESA	65167
1506	115	35.07.01.2007	Purworejo	DESA	65167
1507	115	35.07.01.2008	Sumberoto	DESA	65167
1508	115	35.07.01.2009	Mentaraman	DESA	65167
1509	115	35.07.01.2010	Purwodadi	DESA	65167
1510	116	35.07.02.2001	Sumbermanjing Kulon	DESA	65168
1511	116	35.07.02.2002	Pandanrejo	DESA	65168
1512	116	35.07.02.2003	Sumberkerto	DESA	65168
1513	116	35.07.02.2004	Sempol	DESA	65168
1514	116	35.07.02.2005	Pagak	DESA	65168
1515	116	35.07.02.2006	Tlogorejo	DESA	65168
1516	116	35.07.02.2007	Gampingan	DESA	65168
1517	116	35.07.02.2008	Sumberejo	DESA	65168
1518	117	35.07.03.2001	Wonokerto	DESA	65179
1519	117	35.07.03.2002	Rejosari	DESA	65179
1520	117	35.07.03.2003	Bantur	DESA	65179
1521	117	35.07.03.2004	Wonorejo	DESA	65179
1522	117	35.07.03.2005	Srigonco	DESA	65179
1523	117	35.07.03.2006	Sumberbening	DESA	65179
1524	117	35.07.03.2007	Bandungrejo	DESA	65179
1525	117	35.07.03.2008	Pringgodani	DESA	65179
1526	117	35.07.03.2009	Rejoyoso	DESA	65179
1527	117	35.07.03.2010	Karangsari	DESA	65179
1528	118	35.07.04.2001	Tambakasri	DESA	65176
1529	118	35.07.04.2002	Tegalrejo	DESA	65176
1530	118	35.07.04.2003	Sekarbanyu	DESA	65176
1531	118	35.07.04.2004	Klepu	DESA	65176
1532	118	35.07.04.2005	Ringinkembar	DESA	65176
1533	118	35.07.04.2006	Kedungbanteng	DESA	65176
1534	118	35.07.04.2007	Sitiarjo	DESA	65176
1535	118	35.07.04.2008	Sumberagung	DESA	65176
1536	118	35.07.04.2009	Argotirto	DESA	65176
1537	118	35.07.04.2010	Harjokuncaran	DESA	65176
1538	118	35.07.04.2011	Sumbermanjing Wetan	DESA	65176
1539	118	35.07.04.2012	Ringinsari	DESA	65176
1540	118	35.07.04.2013	Druju	DESA	65176
1541	118	35.07.04.2014	Tambakrejo	DESA	65176
1542	118	35.07.04.2015	Sidoasri	DESA	65176
1543	119	35.07.05.1007	Dampit	KELURAHAN	65181
1544	119	35.07.05.2001	Sukodono	DESA	65181
1545	119	35.07.05.2002	Sumbersuko	DESA	65181
1546	119	35.07.05.2003	Srimulyo	DESA	65181
1547	119	35.07.05.2004	Baturetno	DESA	65181
1548	119	35.07.05.2005	Bumirejo	DESA	65181
1549	119	35.07.05.2006	Amadanom	DESA	65181
1550	119	35.07.05.2008	Pamotan	DESA	65181
1551	119	35.07.05.2009	Majangtengah	DESA	65181
1552	119	35.07.05.2010	Rembun	DESA	65181
1553	119	35.07.05.2011	Pojok	DESA	65181
1554	119	35.07.05.2012	Jambangan	DESA	65181
1555	120	35.07.06.2001	Lebakharjo	DESA	65183
1556	120	35.07.06.2002	Wirotaman	DESA	65183
1557	120	35.07.06.2003	Tamanasri	DESA	65183
1558	120	35.07.06.2004	Tirtomarto	DESA	65183
1559	120	35.07.06.2005	Purwoharjo	DESA	65183
1560	120	35.07.06.2006	Sidorenggo	DESA	65183
1561	120	35.07.06.2007	Tirtomoyo	DESA	65183
1562	120	35.07.06.2008	Argoyuwono	DESA	65183
1563	120	35.07.06.2009	Mulyoasri	DESA	65183
1564	120	35.07.06.2010	Tawangagung	DESA	65183
1565	120	35.07.06.2011	Simojayan	DESA	65183
1566	120	35.07.06.2012	Tamansari	DESA	65183
1567	120	35.07.06.2013	Sonowangi	DESA	65183
1568	121	35.07.07.2001	Dawuhan	DESA	65157
1569	121	35.07.07.2002	Sumberejo	DESA	65157
1570	121	35.07.07.2003	Pandansari	DESA	65157
1571	121	35.07.07.2004	Ngadireso	DESA	65157
1572	121	35.07.07.2005	Wonorejo	DESA	65157
1573	121	35.07.07.2006	Karangnongko	DESA	65157
1574	121	35.07.07.2007	Karanganyar	DESA	65157
1575	121	35.07.07.2008	Jambesari	DESA	65157
1576	121	35.07.07.2009	Ngebruk	DESA	65157
1577	121	35.07.07.2010	Pajaran	DESA	65157
1578	121	35.07.07.2011	Argosuko	DESA	65157
1579	121	35.07.07.2012	Wonomulyo	DESA	65157
1580	121	35.07.07.2013	Belung	DESA	65157
1581	121	35.07.07.2014	Wringinanom	DESA	65157
1582	121	35.07.07.2015	Poncokusumo	DESA	65157
1583	121	35.07.07.2016	Gubugklakah	DESA	65157
1584	121	35.07.07.2017	Ngadas	DESA	65157
1585	122	35.07.08.2001	Sumberputih	DESA	65173
1586	122	35.07.08.2002	Wonoayu	DESA	65173
1587	122	35.07.08.2003	Bambang	DESA	65173
1588	122	35.07.08.2004	Bringin	DESA	65173
1589	122	35.07.08.2005	Dadapan	DESA	65173
1590	122	35.07.08.2006	Patokpicis	DESA	65173
1591	122	35.07.08.2007	Blayu	DESA	65173
1592	122	35.07.08.2008	Codo	DESA	65173
1593	122	35.07.08.2009	Sukolilo	DESA	65173
1594	122	35.07.08.2010	Kidangbang	DESA	65173
1595	122	35.07.08.2011	Sukoanyar	DESA	65173
1596	122	35.07.08.2012	Wajak	DESA	65173
1597	122	35.07.08.2013	Ngembal	DESA	65173
1598	123	35.07.09.1008	Sedayu	KELURAHAN	65175
1599	123	35.07.09.1011	Turen	KELURAHAN	65175
1600	123	35.07.09.2001	Tawangrejeni	DESA	65175
1601	123	35.07.09.2002	Kemulan	DESA	65175
1602	123	35.07.09.2003	Sawahan	DESA	65175
1603	123	35.07.09.2004	Undaan	DESA	65175
1604	123	35.07.09.2005	Gedok Kulon	DESA	65175
1605	123	35.07.09.2006	Gedok Wetan	DESA	65175
1606	123	35.07.09.2007	Talok	DESA	65175
1607	123	35.07.09.2009	Tanggung	DESA	65175
1608	123	35.07.09.2010	Jeru	DESA	65175
1609	123	35.07.09.2012	Pagedangan	DESA	65175
1610	123	35.07.09.2013	Sanankerto	DESA	65175
1611	123	35.07.09.2014	Sananrejo	DESA	65175
1612	123	35.07.09.2015	Kedok	DESA	65175
1613	123	35.07.09.2016	Talangsuko	DESA	65175
1614	123	35.07.09.2017	Tumpukrenteng	DESA	65175
1615	124	35.07.10.2001	Putat Kidul	DESA	65174
1616	124	35.07.10.2002	Gondanglegi Kulon	DESA	65174
1617	124	35.07.10.2003	Sukosari	DESA	65174
1618	124	35.07.10.2004	Gondanglegi Wetan	DESA	65174
1619	124	35.07.10.2005	Sukorejo	DESA	65174
1620	124	35.07.10.2006	Bulupitu	DESA	65174
1621	124	35.07.10.2007	Panggungrejo	DESA	65174
1622	124	35.07.10.2008	Ganjaran	DESA	65174
1623	124	35.07.10.2009	Putat Lor	DESA	65174
1624	124	35.07.10.2010	Urek-Urek	DESA	65174
1625	124	35.07.10.2011	Ketawang	DESA	65174
1626	124	35.07.10.2012	Putukrejo	DESA	65174
1627	124	35.07.10.2013	Sumberjaya	DESA	65174
1628	124	35.07.10.2014	Sepanjang	DESA	65174
1629	125	35.07.11.2001	Putukrejo	DESA	65166
1630	125	35.07.11.2002	Kalipare	DESA	65166
1631	125	35.07.11.2003	Sumberpetung	DESA	65166
1632	125	35.07.11.2004	Sukowilangun	DESA	65166
1633	125	35.07.11.2005	Tumpakrejo	DESA	65166
1634	125	35.07.11.2006	Arjosari	DESA	65166
1635	125	35.07.11.2007	Kalirejo	DESA	65166
1636	125	35.07.11.2008	Arjowilangun	DESA	65166
1637	125	35.07.11.2009	Kaliasri	DESA	65166
1638	126	35.07.12.2001	Ternyang	DESA	65160
1639	126	35.07.12.2002	Senggreng	DESA	65160
1640	126	35.07.12.2003	Sambigede	DESA	65160
1641	126	35.07.12.2004	Ngebruk	DESA	65160
1642	126	35.07.12.2005	Jatiguwi	DESA	65160
1643	126	35.07.12.2006	Sumberpucung	DESA	65160
1644	126	35.07.12.2007	Karangkates	DESA	65160
1645	127	35.07.13.1007	Penarukan	KELURAHAN	65163
1646	127	35.07.13.1009	Cepokomulyo	KELURAHAN	65163
1647	127	35.07.13.1010	Kepanjen	KELURAHAN	65163
1648	127	35.07.13.1013	Ardirejo	KELURAHAN	65163
1649	127	35.07.13.2001	Kemiri	DESA	65163
1650	127	35.07.13.2002	Sengguruh	DESA	65163
1651	127	35.07.13.2003	Mangunrejo	DESA	65163
1652	127	35.07.13.2004	Jenggolo	DESA	65163
1653	127	35.07.13.2005	Kedungpedaringan	DESA	65163
1654	127	35.07.13.2006	Tegalsari	DESA	65163
1655	127	35.07.13.2008	Panggungrejo	DESA	65163
1656	127	35.07.13.2011	Talangagung	DESA	65163
1657	127	35.07.13.2012	Dilem	DESA	65163
1658	127	35.07.13.2014	Sukoraharjo	DESA	65163
1659	127	35.07.13.2015	Curungrejo	DESA	65163
1660	127	35.07.13.2016	Jatirejoyoso	DESA	65163
1661	127	35.07.13.2017	Ngadilangkung	DESA	65163
1662	127	35.07.13.2018	Mojosari	DESA	65163
1663	128	35.07.14.2001	Sudimoro	DESA	65171
1664	128	35.07.14.2002	Kasri	DESA	65171
1665	128	35.07.14.2003	Bakalan	DESA	65171
1666	128	35.07.14.2004	Krebet	DESA	65171
1667	128	35.07.14.2005	Gading	DESA	65171
1668	128	35.07.14.2006	Sukonolo	DESA	65171
1669	128	35.07.14.2007	Lumbangsari	DESA	65171
1670	128	35.07.14.2008	Wandanpuro	DESA	65171
1671	128	35.07.14.2009	Sempalwadak	DESA	65171
1672	128	35.07.14.2010	Bululawang	DESA	65171
1673	128	35.07.14.2011	Krebet Senggrong	DESA	65171
1674	128	35.07.14.2012	Kuwolu	DESA	65171
1675	128	35.07.14.2013	Kasembon	DESA	65171
1676	128	35.07.14.2014	Pringu	DESA	65171
1677	129	35.07.15.2001	Gunungsari	DESA	65172
1678	129	35.07.15.2002	Gunungronggo	DESA	65172
1679	129	35.07.15.2003	Purwosekar	DESA	65172
1680	129	35.07.15.2004	Ngawonggo	DESA	65172
1681	129	35.07.15.2005	Pandanmulyo	DESA	65172
1682	129	35.07.15.2006	Jatisari	DESA	65172
1683	129	35.07.15.2007	Tajinan	DESA	65172
1684	129	35.07.15.2008	Randugading	DESA	65172
1685	129	35.07.15.2009	Jambearjo	DESA	65172
1686	129	35.07.15.2010	Tangkilsari	DESA	65172
1687	129	35.07.15.2011	Sumbersuko	DESA	65172
1688	129	35.07.15.2012	Tambakasri	DESA	65172
1689	130	35.07.16.2001	Ngingit	DESA	65156
1690	130	35.07.16.2002	Kidal	DESA	65156
1691	130	35.07.16.2003	Kambingan	DESA	65156
1692	130	35.07.16.2004	Pandanajeng	DESA	65156
1693	130	35.07.16.2005	Pulungdowo	DESA	65156
1694	130	35.07.16.2006	Bokor	DESA	65156
1695	130	35.07.16.2007	Slamet	DESA	65156
1696	130	35.07.16.2008	Wringinsongo	DESA	65156
1697	130	35.07.16.2009	Jeru	DESA	65156
1698	130	35.07.16.2010	Malangsuko	DESA	65156
1699	130	35.07.16.2011	Tumpang	DESA	65156
1700	130	35.07.16.2012	Tulusbesar	DESA	65156
1701	130	35.07.16.2013	Duwet	DESA	65156
1702	130	35.07.16.2014	Benjor	DESA	65156
1703	130	35.07.16.2015	Duwet Krajan	DESA	65156
1704	131	35.07.17.2001	Taji	DESA	65155
1705	131	35.07.17.2002	Ngadirejo	DESA	65155
1706	131	35.07.17.2003	Kenongo	DESA	65155
1707	131	35.07.17.2004	Sidorejo	DESA	65155
1708	131	35.07.17.2005	Sukopuro	DESA	65155
1709	131	35.07.17.2006	Pandansari Lor	DESA	65155
1710	131	35.07.17.2007	Sidomulyo	DESA	65155
1711	131	35.07.17.2008	Gadingkembar	DESA	65155
1712	131	35.07.17.2009	Argosari	DESA	65155
1713	131	35.07.17.2010	Kemantren	DESA	65155
1714	131	35.07.17.2011	Sukolilo	DESA	65155
1715	131	35.07.17.2012	Gunungjati	DESA	65155
1716	131	35.07.17.2013	Jabung	DESA	65155
1717	131	35.07.17.2014	Slamparejo	DESA	65155
1718	131	35.07.17.2015	Kemiri	DESA	65155
1719	132	35.07.18.2001	Kedungrejo	DESA	65154
1720	132	35.07.18.2002	Banjarejo	DESA	65154
1721	132	35.07.18.2003	Pucangsongo	DESA	65154
1722	132	35.07.18.2004	Sukoanyar	DESA	65154
1723	132	35.07.18.2005	Sumberpasir	DESA	65154
1724	132	35.07.18.2006	Pakiskembar	DESA	65154
1725	132	35.07.18.2007	Sumberkradenan	DESA	65154
1726	132	35.07.18.2008	Ampeldento	DESA	65154
1727	132	35.07.18.2009	Sekarpuro	DESA	65154
1728	132	35.07.18.2010	Mangliawan	DESA	65154
1729	132	35.07.18.2011	Tirtomoyo	DESA	65154
1730	132	35.07.18.2012	Saptorenggo	DESA	65154
1731	132	35.07.18.2013	Asrikaton	DESA	65154
1732	132	35.07.18.2014	Bunut Wetan	DESA	65154
1733	132	35.07.18.2015	Pakisjajar	DESA	65154
1734	133	35.07.19.2001	Permanu	DESA	65162
1735	133	35.07.19.2002	Karangpandan	DESA	65162
1736	133	35.07.19.2003	Glanggang	DESA	65162
1737	133	35.07.19.2004	Wonokerso	DESA	65162
1738	133	35.07.19.2005	Karangduren	DESA	65162
1739	133	35.07.19.2006	Sutojayan	DESA	65162
1740	133	35.07.19.2007	Pakisaji	DESA	65162
1741	133	35.07.19.2008	Jatisari	DESA	65162
1742	133	35.07.19.2009	Wadung	DESA	65162
1743	133	35.07.19.2010	Genengan	DESA	65162
1744	133	35.07.19.2011	Kendalpayak	DESA	65162
1745	133	35.07.19.2012	Kebonagung	DESA	65162
1746	134	35.07.20.2001	Ngajum	DESA	65164
1747	134	35.07.20.2002	Palaan	DESA	65164
1748	134	35.07.20.2003	Ngasem	DESA	65164
1749	134	35.07.20.2004	Banjarsari	DESA	65164
1750	134	35.07.20.2005	Kranggan	DESA	65164
1751	134	35.07.20.2006	Kesamben	DESA	65164
1752	134	35.07.20.2007	Babadan	DESA	65164
1753	134	35.07.20.2008	Balesari	DESA	65164
1754	134	35.07.20.2009	Maguan	DESA	65164
1755	135	35.07.21.2001	Sumbersuko	DESA	65158
1756	135	35.07.21.2002	Mendalanwangi	DESA	65158
1757	135	35.07.21.2003	Sitirejo	DESA	65158
1758	135	35.07.21.2004	Parangargo	DESA	65158
1759	135	35.07.21.2005	Gondowangi	DESA	65158
1760	135	35.07.21.2006	Pandanrejo	DESA	65158
1761	135	35.07.21.2007	Petungsewu	DESA	65158
1762	135	35.07.21.2008	Sukodadi	DESA	65158
1763	135	35.07.21.2009	Sidorahayu	DESA	65158
1764	135	35.07.21.2010	Jedong	DESA	65158
1765	135	35.07.21.2011	Dalisodo	DESA	65158
1766	135	35.07.21.2012	Pandanlandung	DESA	65158
1767	136	35.07.22.2001	Kucur	DESA	65151
1768	136	35.07.22.2002	Kalisongo	DESA	65151
1769	136	35.07.22.2003	Karangwidoro	DESA	65151
1770	136	35.07.22.2004	Petungsewu	DESA	65151
1771	136	35.07.22.2005	Selorejo	DESA	65151
1772	136	35.07.22.2006	Tegalweru	DESA	65151
1773	136	35.07.22.2007	Landungsari	DESA	65151
1774	136	35.07.22.2008	Mulyoagung	DESA	65151
1775	136	35.07.22.2009	Gadingkulon	DESA	65151
1776	136	35.07.22.2010	Sumbersekar	DESA	65151
1777	137	35.07.23.2001	Tegalgondo	DESA	65152
1778	137	35.07.23.2002	Kepuharjo	DESA	65152
1779	137	35.07.23.2003	Ngenep	DESA	65152
1780	137	35.07.23.2004	Ngijo	DESA	65152
1781	137	35.07.23.2005	Ampeldento	DESA	65152
1782	137	35.07.23.2006	Girimoyo	DESA	65152
1783	137	35.07.23.2007	Bocek	DESA	65152
1784	137	35.07.23.2008	Donowarih	DESA	65152
1785	137	35.07.23.2009	Tawangargo	DESA	65152
1786	138	35.07.24.1011	Pagentan	KELURAHAN	65153
1787	138	35.07.24.1014	Losari	KELURAHAN	65153
1788	138	35.07.24.1015	Candirenggo	KELURAHAN	65153
1789	138	35.07.24.2001	Wonorejo	DESA	65153
1790	138	35.07.24.2002	Dengkol	DESA	65153
1791	138	35.07.24.2003	Baturetno	DESA	65153
1792	138	35.07.24.2004	Watugede	DESA	65153
1793	138	35.07.24.2005	Banjararum	DESA	65153
1794	138	35.07.24.2006	Tunjungtirto	DESA	65153
1795	138	35.07.24.2007	Lang-Lang	DESA	65153
1796	138	35.07.24.2008	Purwoasri	DESA	65153
1797	138	35.07.24.2009	Klampok	DESA	65153
1798	138	35.07.24.2010	Gunungrejo	DESA	65153
1799	138	35.07.24.2012	Tamanharjo	DESA	65153
1800	138	35.07.24.2013	Ardimulyo	DESA	65153
1801	138	35.07.24.2016	Toyomarto	DESA	65153
1802	138	35.07.24.2017	Randuagung	DESA	65153
1803	139	35.07.25.1005	Kalirejo	KELURAHAN	65216
1804	139	35.07.25.1010	Lawang	KELURAHAN	65211
1805	139	35.07.25.2001	Sidoluhur	DESA	65216
1806	139	35.07.25.2002	Srigading	DESA	65216
1807	139	35.07.25.2003	Sidodadi	DESA	65216
1808	139	35.07.25.2004	Bedali	DESA	65215
1809	139	35.07.25.2006	Mulyoarjo	DESA	65216
1810	139	35.07.25.2007	Sumberngepoh	DESA	65216
1811	139	35.07.25.2008	Sumberporong	DESA	65216
1812	139	35.07.25.2009	Turirejo	DESA	65213
1813	139	35.07.25.2011	Ketindan	DESA	65214
1814	139	35.07.25.2012	Wonorejo	DESA	65216
1815	140	35.07.26.2001	Bendosari	DESA	65391
1816	140	35.07.26.2002	Sukomulyo	DESA	65391
1817	140	35.07.26.2003	Pujon Kidul	DESA	65391
1818	140	35.07.26.2004	Pandesari	DESA	65391
1819	140	35.07.26.2005	Pujon Lor	DESA	65391
1820	140	35.07.26.2006	Ngroto	DESA	65391
1821	140	35.07.26.2007	Ngabab	DESA	65391
1822	140	35.07.26.2008	Tawangsari	DESA	65391
1823	140	35.07.26.2009	Madiredo	DESA	65391
1824	140	35.07.26.2010	Wiyurejo	DESA	65391
1825	141	35.07.27.2001	Pagersari	DESA	65392
1826	141	35.07.27.2002	Sidodadi	DESA	65392
1827	141	35.07.27.2003	Banjarejo	DESA	65392
1828	141	35.07.27.2004	Purworejo	DESA	65392
1829	141	35.07.27.2005	Ngantru	DESA	65392
1830	141	35.07.27.2006	Banturejo	DESA	65392
1831	141	35.07.27.2007	Pandansari	DESA	65392
1832	141	35.07.27.2008	Mulyorejo	DESA	65392
1833	141	35.07.27.2009	Sumberagung	DESA	65392
1834	141	35.07.27.2010	Kaumrejo	DESA	65392
1835	141	35.07.27.2011	Tulungrejo	DESA	65392
1836	141	35.07.27.2012	Waturejo	DESA	65392
1837	141	35.07.27.2013	Jombok	DESA	65392
1838	142	35.07.28.2001	Pondokagung	DESA	65393
1839	142	35.07.28.2002	Bayem	DESA	65393
1840	142	35.07.28.2003	Pait	DESA	65393
1841	142	35.07.28.2004	Wonoagung	DESA	65393
1842	142	35.07.28.2005	Kasembon	DESA	65393
1843	142	35.07.28.2006	Sukosari	DESA	65393
1844	143	35.07.29.2001	Sidodadi	DESA	65178
1845	143	35.07.29.2002	Gajahrejo	DESA	65178
1846	143	35.07.29.2003	Sindurejo	DESA	65178
1847	143	35.07.29.2004	Gedangan	DESA	65178
1848	143	35.07.29.2005	Segaran	DESA	65178
1849	143	35.07.29.2006	Sumberejo	DESA	65178
1850	143	35.07.29.2007	Tumpakrejo	DESA	65178
1851	143	35.07.29.2008	Girimulyo	DESA	65178
1852	144	35.07.30.2001	Pujiharjo	DESA	65182
1853	144	35.07.30.2002	Sumbertangkil	DESA	65182
1854	144	35.07.30.2003	Kepatihan	DESA	65182
1855	144	35.07.30.2004	Jogomulyan	DESA	65182
1856	144	35.07.30.2005	Tlogosari	DESA	65182
1857	144	35.07.30.2006	Tirtoyudo	DESA	65182
1858	144	35.07.30.2007	Sukorejo	DESA	65182
1859	144	35.07.30.2008	Ampelgading	DESA	65183
1860	144	35.07.30.2009	Tamankuncaran	DESA	65182
1861	144	35.07.30.2010	Gadungsari	DESA	65182
1862	144	35.07.30.2011	Wonoagung	DESA	65182
1863	144	35.07.30.2012	Tamansatriyan	DESA	65182
1864	144	35.07.30.2013	Purwodadi	DESA	65182
1865	145	35.07.31.2001	Slorok	DESA	65165
1866	145	35.07.31.2002	Jatikerto	DESA	65165
1867	145	35.07.31.2003	Ngadirejo	DESA	65165
1868	145	35.07.31.2004	Kromengan	DESA	65165
1869	145	35.07.31.2005	Peniwen	DESA	65165
1870	145	35.07.31.2006	Jambuwer	DESA	65165
1871	145	35.07.31.2007	Karangrejo	DESA	65165
1872	146	35.07.32.2001	Kluwut	DESA	65161
1873	146	35.07.32.2002	Plandi	DESA	65161
1874	146	35.07.32.2003	Plaosan	DESA	65161
1875	146	35.07.32.2004	Kebobang	DESA	65161
1876	146	35.07.32.2005	Sumbertempur	DESA	65161
1877	146	35.07.32.2006	Sumberdem	DESA	65161
1878	146	35.07.32.2007	Wonosari	DESA	65161
1879	146	35.07.32.2008	Bangelan	DESA	65161
1880	147	35.07.33.2001	Clumprit	DESA	65170
1881	147	35.07.33.2002	Suwaru	DESA	65170
1882	147	35.07.33.2003	Kademangan	DESA	65170
1883	147	35.07.33.2004	Balearjo	DESA	65170
1884	147	35.07.33.2005	Kanigoro	DESA	65170
1885	147	35.07.33.2006	Brongkal	DESA	65170
1886	147	35.07.33.2007	Pagelaran	DESA	65170
1887	147	35.07.33.2008	Banjarejo	DESA	65170
1888	147	35.07.33.2009	Karangsuko	DESA	65170
1889	147	35.07.33.2010	Sidorejo	DESA	65170
1890	148	35.08.01.2001	Tegalrejo	DESA	67375
1891	148	35.08.01.2002	Bulurejo	DESA	67375
1892	148	35.08.01.2003	Purorejo	DESA	67375
1893	148	35.08.01.2004	Tempurejo	DESA	67375
1894	148	35.08.01.2005	Tempursari	DESA	67375
1895	148	35.08.01.2006	Pundungsari	DESA	67375
1896	148	35.08.01.2007	Kaliuling	DESA	67375
1897	149	35.08.02.2001	Sidomulyo	DESA	67374
1898	149	35.08.02.2002	Pronojiwo	DESA	67374
1899	149	35.08.02.2003	Tamanayu	DESA	67374
1900	149	35.08.02.2004	Sumberurip	DESA	67374
1901	149	35.08.02.2005	Oro-oro Ombo	DESA	67374
1902	149	35.08.02.2006	Supiturang	DESA	67374
1903	150	35.08.03.2001	Jugosari	DESA	67373
1904	150	35.08.03.2002	Jarit	DESA	67373
1905	150	35.08.03.2003	Candipuro	DESA	67373
1906	150	35.08.03.2004	Sumberejo	DESA	67373
1907	150	35.08.03.2005	Sumberwuluh	DESA	67373
1908	150	35.08.03.2006	Sumbermujur	DESA	67373
1909	150	35.08.03.2007	Penanggal	DESA	67373
1910	150	35.08.03.2008	Tambahrejo	DESA	67373
1911	150	35.08.03.2009	Kloposawit	DESA	67373
1912	150	35.08.03.2010	Tumpeng	DESA	67373
1913	151	35.08.04.2001	Gondoruso	DESA	67372
1914	151	35.08.04.2002	Kalibendo	DESA	67372
1915	151	35.08.04.2003	Bades	DESA	67372
1916	151	35.08.04.2004	Bago	DESA	67372
1917	151	35.08.04.2005	Selok Awar-Awar	DESA	67372
1918	151	35.08.04.2006	Condro	DESA	67372
1919	151	35.08.04.2007	Madurejo	DESA	67372
1920	151	35.08.04.2008	Pasirian	DESA	67372
1921	151	35.08.04.2009	Sememu	DESA	67372
1922	151	35.08.04.2010	Nguter	DESA	67372
1923	151	35.08.04.2011	Selokanyar	DESA	67372
1924	152	35.08.05.2001	Pandanwangi	DESA	67371
1925	152	35.08.05.2002	Sumberjati	DESA	67371
1926	152	35.08.05.2003	Tempeh Kidul	DESA	67371
1927	152	35.08.05.2004	Lempeni	DESA	67371
1928	152	35.08.05.2005	Tempeh Tengah	DESA	67371
1929	152	35.08.05.2006	Kaliwungu	DESA	67371
1930	152	35.08.05.2007	Tempeh Lor	DESA	67371
1931	152	35.08.05.2008	Besuk	DESA	67371
1932	152	35.08.05.2009	Jatisari	DESA	67371
1933	152	35.08.05.2010	Pulo	DESA	67371
1934	152	35.08.05.2011	Gesang	DESA	67371
1935	152	35.08.05.2012	Jokarto	DESA	67371
1936	152	35.08.05.2013	Pandanarum	DESA	67371
1937	153	35.08.06.2001	Jatimulyo	DESA	67383
1938	153	35.08.06.2002	Jatirejo	DESA	67383
1939	153	35.08.06.2003	Jatigono	DESA	67383
1940	153	35.08.06.2004	Sukorejo	DESA	67383
1941	153	35.08.06.2005	Sukosari	DESA	67383
1942	153	35.08.06.2006	Kunir Kidul	DESA	67383
1943	153	35.08.06.2007	Kunir Lor	DESA	67383
1944	153	35.08.06.2008	Kedungmoro	DESA	67383
1945	153	35.08.06.2009	Karanglo	DESA	67383
1946	153	35.08.06.2010	Kabuaran	DESA	67383
1947	153	35.08.06.2011	Dorogowok	DESA	67383
1948	154	35.08.07.2001	Darungan	DESA	67382
1949	154	35.08.07.2002	Kraton	DESA	67382
1950	154	35.08.07.2003	Wotgalih	DESA	67382
1951	154	35.08.07.2004	Tunjungrejo	DESA	67382
1952	154	35.08.07.2005	Yosowilangun Kidul	DESA	67382
1953	154	35.08.07.2006	Yosowilangun Lor	DESA	67382
1954	154	35.08.07.2007	Krai	DESA	67382
1955	154	35.08.07.2008	Karanganyar	DESA	67382
1956	154	35.08.07.2009	Karangrejo	DESA	67382
1957	154	35.08.07.2010	Munder	DESA	67382
1958	154	35.08.07.2011	Kebonsari	DESA	67382
1959	154	35.08.07.2012	Kalipepe	DESA	67382
1960	155	35.08.08.2001	Nogosari	DESA	67359
1961	155	35.08.08.2002	Kedungrejo	DESA	67359
1962	155	35.08.08.2003	Sidorejo	DESA	67359
1963	155	35.08.08.2004	Rowokangkung	DESA	67359
1964	155	35.08.08.2005	Sumbersari	DESA	67359
1965	155	35.08.08.2006	Dawuhan Wetan	DESA	67359
1966	155	35.08.08.2007	Sumberanyar	DESA	67359
1967	156	35.08.09.2001	Wonogriyo	DESA	67381
1968	156	35.08.09.2002	Wonosari	DESA	67381
1969	156	35.08.09.2003	Mangunsari	DESA	67381
1970	156	35.08.09.2004	Tekung	DESA	67381
1971	156	35.08.09.2005	Wonokerto	DESA	67381
1972	156	35.08.09.2006	Tukum	DESA	67381
1973	156	35.08.09.2007	Karangbendo	DESA	67381
1974	156	35.08.09.2008	Klampokarum	DESA	67381
1975	157	35.08.10.1003	Citrodiwangsan	KELURAHAN	67312
1976	157	35.08.10.1004	Ditotrunan	KELURAHAN	67313
1977	157	35.08.10.1005	Jogotrunan	KELURAHAN	67314
1978	157	35.08.10.1009	Jogoyudan	KELURAHAN	67315
1979	157	35.08.10.1010	Rogotrunan	KELURAHAN	67316
1980	157	35.08.10.1011	Tompokersan	KELURAHAN	67311
1981	157	35.08.10.1012	Kepuharjo	KELURAHAN	67316
1982	157	35.08.10.2001	Banjarwaru	DESA	67316
1983	157	35.08.10.2002	Labruk Lor	DESA	67316
1984	157	35.08.10.2006	Denok	DESA	67316
1985	157	35.08.10.2007	Blukon	DESA	67316
1986	157	35.08.10.2008	Boreng	DESA	67316
1987	158	35.08.11.2001	Pasrujambe	DESA	67361
1988	158	35.08.11.2002	Jambekumbu	DESA	67361
1989	158	35.08.11.2003	Sukorejo	DESA	67361
1990	158	35.08.11.2004	Jambearum	DESA	67361
1991	158	35.08.11.2005	Kertosari	DESA	67361
1992	158	35.08.11.2006	Pagowan	DESA	67361
1993	158	35.08.11.2007	Karanganom	DESA	67361
1994	159	35.08.12.2001	Purworejo	DESA	67362
1995	159	35.08.12.2002	Sarikemuning	DESA	67362
1996	159	35.08.12.2003	Pandansari	DESA	67362
1997	159	35.08.12.2004	Senduro	DESA	67362
1998	159	35.08.12.2005	Burno	DESA	67362
1999	159	35.08.12.2006	Kandangtepus	DESA	67362
2000	159	35.08.12.2007	Kandangan	DESA	67362
2001	159	35.08.12.2008	Bedayu	DESA	67362
2002	159	35.08.12.2009	Bedayutalang	DESA	67362
2003	159	35.08.12.2010	Wonocepokoayu	DESA	67362
2004	159	35.08.12.2011	Argosari	DESA	67362
2005	159	35.08.12.2012	Ranupani	DESA	67362
2006	160	35.08.13.2001	Wonokerto	DESA	67353
2007	160	35.08.13.2002	Pakel	DESA	67353
2008	160	35.08.13.2003	Kenongo	DESA	67353
2009	160	35.08.13.2004	Gucialit	DESA	67353
2010	160	35.08.13.2005	Dadapan	DESA	67353
2011	160	35.08.13.2006	Kertowono	DESA	67353
2012	160	35.08.13.2007	Tunjung	DESA	67353
2013	160	35.08.13.2008	Jeruk	DESA	67353
2014	160	35.08.13.2009	Sombo	DESA	67353
2015	161	35.08.14.2001	Barat	DESA	67352
2016	161	35.08.14.2002	Babakan	DESA	67352
2017	161	35.08.14.2003	Mojo	DESA	67352
2018	161	35.08.14.2004	Bodang	DESA	67352
2019	161	35.08.14.2005	Kedawung	DESA	67352
2020	161	35.08.14.2006	Padang	DESA	67352
2021	161	35.08.14.2007	Kalisemut	DESA	67352
2022	161	35.08.14.2008	Merakan	DESA	67352
2023	161	35.08.14.2009	Tanggung	DESA	67352
2024	162	35.08.15.2001	Klanting	DESA	67351
2025	162	35.08.15.2002	Kebonagung	DESA	67351
2026	162	35.08.15.2003	Karangsari	DESA	67351
2027	162	35.08.15.2004	Dawuhan Lor	DESA	67351
2028	162	35.08.15.2005	Kutorenon	DESA	67351
2029	162	35.08.15.2006	Selokbesuki	DESA	67351
2030	162	35.08.15.2007	Sumberejo	DESA	67351
2031	162	35.08.15.2008	Uranggantung	DESA	67351
2032	162	35.08.15.2009	Selokgondang	DESA	67351
2033	162	35.08.15.2010	Bondoyudo	DESA	67351
2034	163	35.08.16.2001	Pandansari	DESA	67358
2035	163	35.08.16.2002	Krasak	DESA	67358
2036	163	35.08.16.2003	Kedungjajang	DESA	67358
2037	163	35.08.16.2004	Wonorejo	DESA	67358
2038	163	35.08.16.2005	Umbul	DESA	67358
2039	163	35.08.16.2006	Curahpetung	DESA	67358
2040	163	35.08.16.2007	Grobogan	DESA	67358
2041	163	35.08.16.2008	Bence	DESA	67358
2042	163	35.08.16.2009	Jatisari	DESA	67358
2043	163	35.08.16.2010	Tempursari	DESA	67358
2044	163	35.08.16.2011	Bandaran	DESA	67358
2045	163	35.08.16.2012	Sawaran Kulon	DESA	67358
2046	164	35.08.17.2001	Banyuputih Kidul	DESA	67355
2047	164	35.08.17.2002	Rojopolo	DESA	67355
2048	164	35.08.17.2003	Kaliboto Kidul	DESA	67355
2049	164	35.08.17.2004	Kaliboto Lor	DESA	67355
2050	164	35.08.17.2005	Sukosari	DESA	67355
2051	164	35.08.17.2006	Jatiroto	DESA	67355
2052	165	35.08.18.2001	Banyuputih Lor	DESA	67354
2053	165	35.08.18.2002	Kalidilem	DESA	67354
2054	165	35.08.18.2003	Tunjung	DESA	67354
2055	165	35.08.18.2004	Gedangmas	DESA	67354
2056	165	35.08.18.2005	Kalipenggung	DESA	67354
2057	165	35.08.18.2006	Ranulogong	DESA	67354
2058	165	35.08.18.2007	Randuagung	DESA	67354
2059	165	35.08.18.2008	Ledoktempuro	DESA	67354
2060	165	35.08.18.2009	Pajarakan	DESA	67354
2061	165	35.08.18.2010	Buwek	DESA	67354
2062	165	35.08.18.2011	Ranuwurung	DESA	67354
2063	165	35.08.18.2012	Salak	DESA	67354
2064	166	35.08.19.2001	Kebonan	DESA	67356
2065	166	35.08.19.2002	Kudus	DESA	67356
2066	166	35.08.19.2003	Duren	DESA	67356
2067	166	35.08.19.2004	Sumberwringin	DESA	67356
2068	166	35.08.19.2005	Papringan	DESA	67356
2069	166	35.08.19.2006	Ranupakis	DESA	67356
2070	166	35.08.19.2007	Tegalrandu	DESA	67356
2071	166	35.08.19.2008	Klakah	DESA	67356
2072	166	35.08.19.2009	Mlawang	DESA	67356
2073	166	35.08.19.2010	Sruni	DESA	67356
2074	166	35.08.19.2011	Tegalciut	DESA	67356
2075	166	35.08.19.2012	Sawaran Lor	DESA	67356
2076	167	35.08.20.2001	Jenggrong	DESA	67357
2077	167	35.08.20.2002	Meninjo	DESA	67357
2078	167	35.08.20.2003	Tegalbangsri	DESA	67357
2079	167	35.08.20.2004	Sumberpetung	DESA	67357
2080	167	35.08.20.2005	Alun-Alun	DESA	67357
2081	167	35.08.20.2006	Ranubedali	DESA	67357
2082	167	35.08.20.2007	Ranuyoso	DESA	67357
2083	167	35.08.20.2008	Wonoayu	DESA	67357
2084	167	35.08.20.2009	Penawungan	DESA	67357
2085	167	35.08.20.2010	Wates Kulon	DESA	67357
2086	167	35.08.20.2011	Wates Wetan	DESA	67357
2087	168	35.08.21.2001	Sumbersuko	DESA	67316
2088	168	35.08.21.2002	Kebonsari	DESA	67316
2089	168	35.08.21.2003	Grati	DESA	67316
2090	168	35.08.21.2004	Labruk Kidul	DESA	67316
2091	168	35.08.21.2005	Mojosari	DESA	67316
2092	168	35.08.21.2006	Sentul	DESA	67316
2093	168	35.08.21.2007	Purwosono	DESA	67316
2094	168	35.08.21.2008	Petahunan	DESA	67316
2095	169	35.09.01.2001	Padomasan	DESA	68168
2096	169	35.09.01.2002	Keting	DESA	68168
2097	169	35.09.01.2003	Jombang	DESA	68168
2098	169	35.09.01.2004	Ngampelrejo	DESA	68168
2099	169	35.09.01.2005	Wringinagung	DESA	68168
2100	169	35.09.01.2006	Sarimulyo	DESA	68168
2101	170	35.09.02.2001	Cakru	DESA	68167
2102	170	35.09.02.2002	Paseban	DESA	68167
2103	170	35.09.02.2003	Kraton	DESA	68167
2104	170	35.09.02.2004	Kencong	DESA	68167
2105	170	35.09.02.2005	Wonorejo	DESA	68167
2106	171	35.09.03.2001	Jamintoro	DESA	68156
2107	171	35.09.03.2002	Jatiroto	DESA	68156
2108	171	35.09.03.2003	Kaliglagah	DESA	68156
2109	171	35.09.03.2004	Jambesari	DESA	68156
2110	171	35.09.03.2005	Yosorati	DESA	68156
2111	171	35.09.03.2006	Sumberagung	DESA	68156
2112	171	35.09.03.2007	Gelang	DESA	68156
2113	171	35.09.03.2008	Rowotengah	DESA	68156
2114	171	35.09.03.2009	Pringgowirawan	DESA	68156
2115	171	35.09.03.2010	Karangbayat	DESA	68156
2116	172	35.09.04.2001	Kepanjen	DESA	68165
2117	172	35.09.04.2002	Mayangan	DESA	68165
2118	172	35.09.04.2003	Gumukmas	DESA	68165
2119	172	35.09.04.2004	Menampu	DESA	68165
2120	172	35.09.04.2005	Tembokrejo	DESA	68165
2121	172	35.09.04.2006	Purwoasri	DESA	68165
2122	172	35.09.04.2007	Bagorejo	DESA	68165
2123	172	35.09.04.2008	Karangrejo	DESA	68165
2124	173	35.09.05.2001	Sukoreno	DESA	68166
2125	173	35.09.05.2002	Sidorejo	DESA	68166
2126	173	35.09.05.2003	Gunungsari	DESA	68166
2127	173	35.09.05.2004	Gadingrejo	DESA	68166
2128	173	35.09.05.2005	Umbulrejo	DESA	68166
2129	173	35.09.05.2006	Umbulsari	DESA	68166
2130	173	35.09.05.2007	Tanjungsari	DESA	68166
2131	173	35.09.05.2008	Tegalwangi	DESA	68166
2132	173	35.09.05.2009	Paleran	DESA	68166
2133	173	35.09.05.2010	Mundurejo	DESA	68166
2134	174	35.09.06.2001	Tanggulkulon	DESA	68155
2135	174	35.09.06.2002	Tanggulwetan	DESA	68155
2136	174	35.09.06.2003	Patemon	DESA	68155
2137	174	35.09.06.2004	Darungan	DESA	68155
2138	174	35.09.06.2005	Manggisan	DESA	68155
2139	174	35.09.06.2006	Selodakon	DESA	68155
2140	174	35.09.06.2007	Kramat Sukoharjo	DESA	68155
2141	174	35.09.06.2008	Klatakan	DESA	68155
2142	175	35.09.07.2001	Pondokjoyo	DESA	68157
2143	175	35.09.07.2002	Pondokdalem	DESA	68157
2144	175	35.09.07.2003	Rejoagung	DESA	68157
2145	175	35.09.07.2004	Semboro	DESA	68157
2146	175	35.09.07.2005	Sidomekar	DESA	68157
2147	175	35.09.07.2006	Sidomulyo	DESA	68157
2148	176	35.09.08.2001	Mlokorejo	DESA	68164
2149	176	35.09.08.2002	Mojomulyo	DESA	68164
2150	176	35.09.08.2003	Mojosari	DESA	68164
2151	176	35.09.08.2004	Pugerkulon	DESA	68164
2152	176	35.09.08.2005	Wringintelu	DESA	68164
2153	176	35.09.08.2006	Kasiyan	DESA	68164
2154	176	35.09.08.2007	Bagon	DESA	68164
2155	176	35.09.08.2008	Kasiyan Timur	DESA	68164
2156	176	35.09.08.2009	Wonosari	DESA	68164
2157	176	35.09.08.2010	Jambearum	DESA	68164
2158	176	35.09.08.2011	Grenden	DESA	68164
2159	176	35.09.08.2012	Pugerwetan	DESA	68164
2160	177	35.09.09.2001	Curahkalong	DESA	68154
2161	177	35.09.09.2002	Gambirono	DESA	68154
2162	177	35.09.09.2003	Bangsalsari	DESA	68154
2163	177	35.09.09.2004	Tugusari	DESA	68154
2164	177	35.09.09.2005	Karangsono	DESA	68154
2165	177	35.09.09.2006	Sukorejo	DESA	68154
2166	177	35.09.09.2007	Langkap	DESA	68154
2167	177	35.09.09.2008	Tisnogambar	DESA	68154
2168	177	35.09.09.2009	Petung	DESA	68154
2169	177	35.09.09.2010	Banjarsari	DESA	68154
2170	177	35.09.09.2011	Badean	DESA	68154
2171	178	35.09.10.2001	Karangduren	DESA	68161
2172	178	35.09.10.2002	Karang Semanding	DESA	68161
2173	178	35.09.10.2003	Tutul	DESA	68161
2174	178	35.09.10.2004	Balungkulon	DESA	68161
2175	178	35.09.10.2005	Balunglor	DESA	68161
2176	178	35.09.10.2006	Balungkidul	DESA	68161
2177	178	35.09.10.2007	Curahlele	DESA	68161
2178	178	35.09.10.2008	Gumelar	DESA	68161
2179	179	35.09.11.2001	Lojejer	DESA	68162
2180	179	35.09.11.2002	Ampel	DESA	68162
2181	179	35.09.11.2003	Tamansari	DESA	68162
2182	179	35.09.11.2004	Dukuhdempok	DESA	68162
2183	179	35.09.11.2005	Glundengan	DESA	68162
2184	179	35.09.11.2006	Tanjungrejo	DESA	68162
2185	179	35.09.11.2007	Kesilir	DESA	68162
2186	180	35.09.12.2001	Tegalsari	DESA	68172
2187	180	35.09.12.2002	Sabrang	DESA	68172
2188	180	35.09.12.2003	Sumberejo	DESA	68172
2189	180	35.09.12.2004	Ambulu	DESA	68172
2190	180	35.09.12.2005	Karanganyar	DESA	68132
2191	180	35.09.12.2006	Andongsari	DESA	68172
2192	180	35.09.12.2007	Pontang	DESA	68172
2193	181	35.09.13.2001	Nogosari	DESA	68152
2194	181	35.09.13.2002	Curahmalang	DESA	68152
2195	181	35.09.13.2003	Rowotamtu	DESA	68152
2196	181	35.09.13.2004	Kaliwining	DESA	68152
2197	181	35.09.13.2005	Pecoro	DESA	68152
2198	181	35.09.13.2006	Rambipuji	DESA	68152
2199	181	35.09.13.2007	Gugut	DESA	68152
2200	181	35.09.13.2008	Rambigundam	DESA	68152
2201	182	35.09.14.2001	Pakis	DESA	68153
2202	182	35.09.14.2002	Kemuning Sari Lor	DESA	68153
2203	182	35.09.14.2003	Panti	DESA	68153
2204	182	35.09.14.2004	Glagahwero	DESA	68153
2205	182	35.09.14.2005	Suci	DESA	68153
2206	182	35.09.14.2006	Kemiri	DESA	68153
2207	182	35.09.14.2007	Serut	DESA	68153
2208	183	35.09.15.2001	Jubung	DESA	68151
2209	183	35.09.15.2002	Dukuhmencek	DESA	68151
2210	183	35.09.15.2003	Sukorambi	DESA	68151
2211	183	35.09.15.2004	Karangpring	DESA	68151
2212	183	35.09.15.2005	Klungkung	DESA	68151
2213	184	35.09.16.2001	Kemuningsarikidul	DESA	68171
2214	184	35.09.16.2002	Wonojati	DESA	68171
2215	184	35.09.16.2003	Jenggawah	DESA	68171
2216	184	35.09.16.2004	Kertonegoro	DESA	68171
2217	184	35.09.16.2005	Sruni	DESA	68171
2218	184	35.09.16.2006	Jatisari	DESA	68171
2219	184	35.09.16.2007	Jatimulyo	DESA	68171
2220	184	35.09.16.2008	Cangkring	DESA	68171
2221	185	35.09.17.2001	Sukamakmur	DESA	68175
2222	185	35.09.17.2002	Mangaran	DESA	68175
2223	185	35.09.17.2003	Pancakarya	DESA	68175
2224	185	35.09.17.2004	Ajung	DESA	68175
2225	185	35.09.17.2005	Klompangan	DESA	68175
2226	185	35.09.17.2006	Wirowongso	DESA	68175
2227	185	35.09.17.2007	Rowoindah	DESA	68175
2228	186	35.09.18.2001	Sidodadi	DESA	68173
2229	186	35.09.18.2002	Tempurejo	DESA	68173
2230	186	35.09.18.2003	Andongrejo	DESA	68173
2231	186	35.09.18.2004	Pondokrejo	DESA	68173
2232	186	35.09.18.2005	Wonoasri	DESA	68173
2233	186	35.09.18.2006	Curahnongko	DESA	68173
2234	186	35.09.18.2007	Curahtakir	DESA	68173
2235	186	35.09.18.2008	Sanenrejo	DESA	68173
2236	187	35.09.19.1001	Mangli	KELURAHAN	68136
2237	187	35.09.19.1002	Sempusari	KELURAHAN	68135
2238	187	35.09.19.1003	Kebonagung	KELURAHAN	68137
2239	187	35.09.19.1004	Kaliwates	KELURAHAN	68133
2240	187	35.09.19.1005	Jemberkidul	KELURAHAN	68131
2241	187	35.09.19.1006	Kepatihan	KELURAHAN	68137
2242	187	35.09.19.1007	Tegalbesar	KELURAHAN	68132
2243	188	35.09.20.1001	Banjarsengon	KELURAHAN	68118
2244	188	35.09.20.1002	Jumerto	KELURAHAN	68114
2245	188	35.09.20.1003	Gebang	KELURAHAN	68117
2246	188	35.09.20.1004	Slawu	KELURAHAN	68116
2247	188	35.09.20.1005	Bintoro	KELURAHAN	68113
2248	188	35.09.20.1006	Jemberlor	KELURAHAN	68118
2249	188	35.09.20.1007	Patrang	KELURAHAN	68111
2250	188	35.09.20.1008	Baratan	KELURAHAN	68112
2251	189	35.09.21.1001	Kebonsari	KELURAHAN	68122
2252	189	35.09.21.1002	Sumbersari	KELURAHAN	68121
2253	189	35.09.21.1003	Kranjingan	KELURAHAN	68126
2254	189	35.09.21.1004	Karangrejo	KELURAHAN	68124
2255	189	35.09.21.1005	Tegalgede	KELURAHAN	68124
2256	189	35.09.21.1006	Wirolegi	KELURAHAN	68124
2257	189	35.09.21.1007	Antirogo	KELURAHAN	68125
2258	190	35.09.22.2001	Kemuninglor	DESA	68191
2259	190	35.09.22.2002	Darsono	DESA	68191
2260	190	35.09.22.2003	Arjasa	DESA	68191
2261	190	35.09.22.2004	Candijati	DESA	68191
2262	190	35.09.22.2005	Biting	DESA	68191
2263	190	35.09.22.2006	Kamal	DESA	68191
2264	191	35.09.23.2001	Lengkong	DESA	68174
2265	191	35.09.23.2002	Kawangrejo	DESA	68174
2266	191	35.09.23.2003	Tamansari	DESA	68174
2267	191	35.09.23.2004	Mumbulsari	DESA	68174
2268	191	35.09.23.2005	Suco	DESA	68174
2269	191	35.09.23.2006	Lampeji	DESA	68174
2270	191	35.09.23.2007	Karang Kedawung	DESA	68174
2271	192	35.09.24.2001	Patemon	DESA	68181
2272	192	35.09.24.2002	Bedadung	DESA	68181
2273	192	35.09.24.2003	Sumberpinang	DESA	68181
2274	192	35.09.24.2004	Subo	DESA	68181
2275	192	35.09.24.2005	Kertosari	DESA	68181
2276	192	35.09.24.2006	Jatian	DESA	68181
2277	192	35.09.24.2007	Pakusari	DESA	68181
2278	193	35.09.25.2001	Sucopangepok	DESA	68192
2279	193	35.09.25.2002	Panduman	DESA	68192
2280	193	35.09.25.2003	Sukojember	DESA	68192
2281	193	35.09.25.2004	Jelbuk	DESA	68192
2282	193	35.09.25.2005	Sukowiryo	DESA	68192
2283	193	35.09.25.2006	Sugerkidul	DESA	68192
2284	194	35.09.26.2001	Mrawan	DESA	68182
2285	194	35.09.26.2002	Mayang	DESA	68182
2286	194	35.09.26.2003	Seputih	DESA	68182
2287	194	35.09.26.2004	Tegalwaru	DESA	68182
2288	194	35.09.26.2005	Tegalrejo	DESA	68118
2289	194	35.09.26.2006	Sumberkejayan	DESA	68182
2290	194	35.09.26.2007	Sidomukti	DESA	68182
2291	195	35.09.27.2001	Gumuksari	DESA	68193
2292	195	35.09.27.2002	Sukoreno	DESA	68193
2293	195	35.09.27.2003	Patempuran	DESA	68193
2294	195	35.09.27.2004	Sumberkalong	DESA	68193
2295	195	35.09.27.2005	Sumberjeruk	DESA	68193
2296	195	35.09.27.2006	Glagahwero	DESA	68193
2297	195	35.09.27.2007	Kalisat	DESA	68193
2298	195	35.09.27.2008	Ajung	DESA	68193
2299	195	35.09.27.2009	Plalangan	DESA	68113
2300	195	35.09.27.2010	Gambiran	DESA	68193
2301	195	35.09.27.2011	Sumberketempa	DESA	68193
2302	195	35.09.27.2012	Sebanen	DESA	68193
2303	196	35.09.28.2001	Lembengan	DESA	68196
2304	196	35.09.28.2002	Suren	DESA	68196
2305	196	35.09.28.2003	Karangpaiton	DESA	68196
2306	196	35.09.28.2004	Sumberanget	DESA	68196
2307	196	35.09.28.2005	Sukogidri	DESA	68196
2308	196	35.09.28.2006	Ledokombo	DESA	68196
2309	196	35.09.28.2007	Sumberlesung	DESA	68196
2310	196	35.09.28.2008	Sumbersalak	DESA	68196
2311	196	35.09.28.2009	Slateng	DESA	68196
2312	196	35.09.28.2010	Sumberbulus	DESA	68196
2313	197	35.09.29.2001	Sumberwringin	DESA	68194
2314	197	35.09.29.2002	Sukokerto	DESA	68194
2315	197	35.09.29.2003	Sumberwaru	DESA	68194
2316	197	35.09.29.2004	Sukowono	DESA	68194
2317	197	35.09.29.2005	Baletbaru	DESA	68194
2318	197	35.09.29.2006	Sukorejo	DESA	68194
2319	197	35.09.29.2007	Sukosari	DESA	68194
2320	197	35.09.29.2008	Arjasa	DESA	68194
2321	197	35.09.29.2009	Sumberdanti	DESA	68194
2322	197	35.09.29.2010	Pocangan	DESA	68194
2323	197	35.09.29.2011	Dawuhanmangli	DESA	68194
2324	197	35.09.29.2012	Mojogemi	DESA	68194
2325	198	35.09.30.2001	Sempolan	DESA	68184
2326	198	35.09.30.2002	Harjomulyo	DESA	68184
2327	198	35.09.30.2003	Karangharjo	DESA	68184
2328	198	35.09.30.2004	Silo	DESA	68184
2329	198	35.09.30.2005	Pace	DESA	68184
2330	198	35.09.30.2006	Mulyorejo	DESA	68184
2331	198	35.09.30.2007	Sumberjati	DESA	68184
2332	198	35.09.30.2008	Garahan	DESA	68184
2333	198	35.09.30.2009	Sidomulyo	DESA	68184
2334	199	35.09.31.2001	Plerean	DESA	68195
2335	199	35.09.31.2002	Sumberpakem	DESA	68195
2336	199	35.09.31.2003	Pringgondani	DESA	68195
2337	199	35.09.31.2004	Randuagung	DESA	68195
2338	199	35.09.31.2005	Cumedak	DESA	68195
2339	199	35.09.31.2006	Sumberjambe	DESA	68195
2340	199	35.09.31.2007	Gunungmalang	DESA	68195
2341	199	35.09.31.2008	Jambearum	DESA	68195
2342	199	35.09.31.2009	Rowosari	DESA	68195
2343	200	35.10.01.2001	Sarongan	DESA	68488
2344	200	35.10.01.2002	Pesanggaran	DESA	68488
2345	200	35.10.01.2004	Sumberagung	DESA	68488
2346	200	35.10.01.2009	Kandangan	DESA	68488
2347	200	35.10.01.2010	Sumbermulyo	DESA	68488
2348	201	35.10.02.2001	Sukorejo	DESA	68487
2349	201	35.10.02.2002	Sambirejo	DESA	68487
2350	201	35.10.02.2003	Temurejo	DESA	68487
2351	201	35.10.02.2004	Bangorejo	DESA	68487
2352	201	35.10.02.2005	Kebondalem	DESA	68487
2353	201	35.10.02.2006	Sambimulyo	DESA	68487
2354	201	35.10.02.2007	Ringintelu	DESA	68487
2355	202	35.10.03.2001	Grajagan	DESA	68483
2356	202	35.10.03.2002	Sumberasri	DESA	68483
2357	202	35.10.03.2003	Glagahagung	DESA	68483
2358	202	35.10.03.2004	Sidorejo	DESA	68483
2359	202	35.10.03.2005	Purwoharjo	DESA	68483
2360	202	35.10.03.2006	Bulurejo	DESA	68483
2361	202	35.10.03.2007	Kradenan	DESA	68483
2362	202	35.10.03.2008	Karetan	DESA	68483
2363	203	35.10.04.2001	Purwoasri	DESA	68484
2364	203	35.10.04.2002	Kendalrejo	DESA	68484
2365	203	35.10.04.2003	Kedungasri	DESA	68484
2366	203	35.10.04.2004	Kedungwungu	DESA	68484
2367	203	35.10.04.2005	Tegaldlimo	DESA	68484
2368	203	35.10.04.2006	Wringinpitu	DESA	68484
2369	203	35.10.04.2007	Kedunggebang	DESA	68484
2370	203	35.10.04.2008	Purwoagung	DESA	68484
2371	203	35.10.04.2009	Kalipait	DESA	68484
2372	204	35.10.05.2001	Sumberberas	DESA	68472
2373	204	35.10.05.2002	Kedungrejo	DESA	68472
2374	204	35.10.05.2003	Tembokrejo	DESA	68472
2375	204	35.10.05.2004	Sumbersewu	DESA	68472
2376	204	35.10.05.2005	Blambangan	DESA	68472
2377	204	35.10.05.2006	Tapanrejo	DESA	68472
2378	204	35.10.05.2007	Wringinputih	DESA	68472
2379	204	35.10.05.2008	Tambakrejo	DESA	68472
2380	204	35.10.05.2009	Kedungringin	DESA	68472
2381	204	35.10.05.2010	Kumendung	DESA	68472
2382	205	35.10.06.2001	Plampangrejo	DESA	68482
2383	205	35.10.06.2002	Tampo	DESA	68482
2384	205	35.10.06.2003	Sembulung	DESA	68482
2385	205	35.10.06.2004	Cluring	DESA	68482
2386	205	35.10.06.2005	Benculuk	DESA	68482
2387	205	35.10.06.2006	Sraten	DESA	68482
2388	205	35.10.06.2007	Tamanagung	DESA	68482
2389	205	35.10.06.2008	Sarimulyo	DESA	68482
2390	205	35.10.06.2009	Kaliploso	DESA	68482
2391	206	35.10.07.2001	Purwodadi	DESA	68486
2392	206	35.10.07.2002	Jajag	DESA	68486
2393	206	35.10.07.2007	Gambiran	DESA	68486
2394	206	35.10.07.2008	Yosomulyo	DESA	68486
2395	206	35.10.07.2009	Wringinrejo	DESA	68486
2396	206	35.10.07.2010	Wringinagung	DESA	68486
2397	207	35.10.08.2001	Bagorejo	DESA	68471
2398	207	35.10.08.2002	Wonosobo	DESA	68471
2399	207	35.10.08.2003	Sukonatar	DESA	68471
2400	207	35.10.08.2004	Kebaman	DESA	68471
2401	207	35.10.08.2005	Sumbersari	DESA	68471
2402	207	35.10.08.2006	Parijatah Wetan	DESA	68471
2403	207	35.10.08.2007	Parijatah Kulon	DESA	68471
2404	207	35.10.08.2008	Rejoagung	DESA	68471
2405	207	35.10.08.2009	Kepundungan	DESA	68471
2406	207	35.10.08.2010	Sukomaju	DESA	68471
2407	208	35.10.09.2001	Kembiritan	DESA	68465
2408	208	35.10.09.2002	Genteng Wetan	DESA	68465
2409	208	35.10.09.2003	Genteng Kulon	DESA	68465
2410	208	35.10.09.2004	Setail	DESA	68465
2411	208	35.10.09.2005	Kaligondo	DESA	68465
2412	209	35.10.10.2001	Tegalharjo	DESA	68466
2413	209	35.10.10.2002	Sepanjang	DESA	68466
2414	209	35.10.10.2003	Karangharjo	DESA	68466
2415	209	35.10.10.2004	Tulungrejo	DESA	68466
2416	209	35.10.10.2005	Sumbergondo	DESA	68466
2417	209	35.10.10.2006	Bumiharjo	DESA	68466
2418	209	35.10.10.2007	Margomulyo	DESA	68466
2419	210	35.10.11.2001	Kalibarukulon	DESA	68467
2420	210	35.10.11.2002	Kalibarumanis	DESA	68467
2421	210	35.10.11.2003	Kalibaruwetan	DESA	68467
2422	210	35.10.11.2004	Kajarharjo	DESA	68467
2423	210	35.10.11.2005	Banyuanyar	DESA	68467
2424	210	35.10.11.2006	Kebonrejo	DESA	68467
2425	211	35.10.12.2001	Gambor	DESA	68464
2426	211	35.10.12.2002	Alasmalang	DESA	68464
2427	211	35.10.12.2003	Benelan Kidul	DESA	68464
2428	211	35.10.12.2004	Lemahbangkulon	DESA	68464
2429	211	35.10.12.2005	Singojuruh	DESA	68464
2430	211	35.10.12.2006	Gumirih	DESA	68464
2431	211	35.10.12.2007	Cantuk	DESA	68464
2432	211	35.10.12.2008	Padang	DESA	68464
2433	211	35.10.12.2009	Singolatren	DESA	68464
2434	211	35.10.12.2010	Kemiri	DESA	68464
2435	211	35.10.12.2011	Sumberbaru	DESA	68464
2436	212	35.10.13.2001	Aliyan	DESA	68462
2437	212	35.10.13.2002	Mangir	DESA	68462
2438	212	35.10.13.2006	Gladag	DESA	68462
2439	212	35.10.13.2007	Bubuk	DESA	68462
2440	212	35.10.13.2008	Lemahbangdewo	DESA	68462
2441	212	35.10.13.2010	Gitik	DESA	68462
2442	212	35.10.13.2012	Karangbendo	DESA	68462
2443	212	35.10.13.2013	Rogojampi	DESA	68462
2444	212	35.10.13.2014	Pengatigan	DESA	68462
2445	212	35.10.13.2018	Kedaleman	DESA	68462
2446	213	35.10.14.2001	Bareng	DESA	68461
2447	213	35.10.14.2002	Bunder	DESA	68461
2448	213	35.10.14.2003	Gombolirang	DESA	68461
2449	213	35.10.14.2004	Benelan Lor	DESA	68461
2450	213	35.10.14.2005	Labanasem	DESA	68461
2451	213	35.10.14.2006	Pakistaji	DESA	68461
2452	213	35.10.14.2009	Pondoknongko	DESA	68461
2453	213	35.10.14.2010	Dadapan	DESA	68461
2454	213	35.10.14.2011	Kedayunan	DESA	68461
2455	213	35.10.14.2012	Kabat	DESA	68461
2456	213	35.10.14.2013	Macan Putih	DESA	68461
2457	213	35.10.14.2014	Tambong	DESA	68461
2458	213	35.10.14.2015	Pendarungan	DESA	68461
2459	213	35.10.14.2016	Kalirejo	DESA	68461
2460	214	35.10.15.1002	Bakungan	KELURAHAN	68431
2461	214	35.10.15.1003	Banjarsari	KELURAHAN	68432
2462	214	35.10.15.2001	Rejosari	DESA	68432
2463	214	35.10.15.2004	Kemiren	DESA	68432
2464	214	35.10.15.2005	Olehsari	DESA	68432
2465	214	35.10.15.2006	Glagah	DESA	68432
2466	214	35.10.15.2007	Paspan	DESA	68432
2467	214	35.10.15.2010	Tamansuruh	DESA	68432
2468	214	35.10.15.2011	Kenjo	DESA	68432
2469	214	35.10.15.2012	Kampunganyar	DESA	68432
2470	215	35.10.16.1001	Pakis	KELURAHAN	68419
2471	215	35.10.16.1002	Sobo	KELURAHAN	68418
2472	215	35.10.16.1003	Kebalenan	KELURAHAN	68417
2473	215	35.10.16.1004	Penganjuran	KELURAHAN	68416
2474	215	35.10.16.1005	Tukangkayu	KELURAHAN	68416
2475	215	35.10.16.1006	Kertosari	KELURAHAN	68418
2476	215	35.10.16.1007	Karangrejo	KELURAHAN	68411
2477	215	35.10.16.1008	Kepatihan	KELURAHAN	68411
2478	215	35.10.16.1009	Panderejo	KELURAHAN	68415
2479	215	35.10.16.1010	Singonegaran	KELURAHAN	68415
2480	215	35.10.16.1011	Temenggungan	KELURAHAN	68412
2481	215	35.10.16.1012	Kampungmelayu	KELURAHAN	68412
2482	215	35.10.16.1013	Kampungmandar	KELURAHAN	68419
2483	215	35.10.16.1014	Lateng	KELURAHAN	68413
2484	215	35.10.16.1015	Singotrunan	KELURAHAN	68414
2485	215	35.10.16.1016	Pengantigan	KELURAHAN	68414
2486	215	35.10.16.1017	Tamanbaru	KELURAHAN	68416
2487	215	35.10.16.1018	Sumberrejo	KELURAHAN	68419
2488	216	35.10.17.1002	Boyolangu	KELURAHAN	68424
2489	216	35.10.17.1003	Mojopanggung	KELURAHAN	68425
2490	216	35.10.17.1004	Penataban	KELURAHAN	68422
2491	216	35.10.17.1005	Giri	KELURAHAN	68423
2492	216	35.10.17.2001	Jambesari	DESA	68425
2493	216	35.10.17.2006	Grogol	DESA	68425
2494	217	35.10.18.2001	Bangsring	DESA	68453
2495	217	35.10.18.2002	Bengkak	DESA	68453
2496	217	35.10.18.2003	Alasbuluh	DESA	68453
2497	217	35.10.18.2004	Wongsorejo	DESA	68453
2498	217	35.10.18.2005	Sumberkencono	DESA	68453
2499	217	35.10.18.2006	Sidodadi	DESA	68453
2500	217	35.10.18.2007	Bajulmati	DESA	68453
2501	217	35.10.18.2008	Watukebo	DESA	68453
2502	217	35.10.18.2009	Alasrejo	DESA	68453
2503	217	35.10.18.2010	Sidowangi	DESA	68453
2504	217	35.10.18.2011	Sumberanyar	DESA	68453
2505	217	35.10.18.2012	Bimorejo	DESA	68453
2506	218	35.10.19.2001	Songgon	DESA	68463
2507	218	35.10.19.2002	Balak	DESA	68463
2508	218	35.10.19.2003	Sragi	DESA	68463
2509	218	35.10.19.2004	Parangharjo	DESA	68463
2510	218	35.10.19.2005	Bedewang	DESA	68463
2511	218	35.10.19.2006	Bayu	DESA	68463
2512	218	35.10.19.2007	Sumberarum	DESA	68463
2513	218	35.10.19.2008	Sumberbulu	DESA	68463
2514	218	35.10.19.2009	Bangunsari	DESA	68463
2515	219	35.10.20.2001	Sempu	DESA	68468
2516	219	35.10.20.2002	Jambewangi	DESA	68468
2517	219	35.10.20.2003	Karangsari	DESA	68468
2518	219	35.10.20.2004	Temuguruh	DESA	68468
2519	219	35.10.20.2005	Gendoh	DESA	68468
2520	219	35.10.20.2006	Temuasri	DESA	68468
2521	219	35.10.20.2007	Tegalarum	DESA	68468
2522	220	35.10.21.1001	Kalipuro	KELURAHAN	68455
2523	220	35.10.21.1002	Klatak	KELURAHAN	68421
2524	220	35.10.21.1006	Gombengsari	KELURAHAN	68455
2525	220	35.10.21.1007	Bulusan	KELURAHAN	68455
2526	220	35.10.21.2003	Ketapang	DESA	68455
2527	220	35.10.21.2004	Pesucen	DESA	68455
2528	220	35.10.21.2005	Kelir	DESA	68455
2529	220	35.10.21.2008	Telemung	DESA	68455
2530	220	35.10.21.2009	Bulusari	DESA	68455
2531	221	35.10.22.2001	Buluagung	DESA	68489
2532	221	35.10.22.2002	Siliragung	DESA	68489
2533	221	35.10.22.2003	Kesilir	DESA	68489
2534	221	35.10.22.2004	Seneporejo	DESA	68489
2535	221	35.10.22.2005	Barurejo	DESA	68489
2536	222	35.10.23.2001	Tegalsari	DESA	68485
2537	222	35.10.23.2002	Karangdoro	DESA	68485
2538	222	35.10.23.2003	Tamansari	DESA	68485
2539	222	35.10.23.2004	Dasri	DESA	68485
2540	222	35.10.23.2005	Karangmulyo	DESA	68485
2541	222	35.10.23.2006	Tegalrejo	DESA	68485
2542	223	35.10.24.2001	Gumuk	DESA	68454
2543	223	35.10.24.2002	Jelun	DESA	68454
2544	223	35.10.24.2003	Licin	DESA	68454
2545	223	35.10.24.2004	Banjar	DESA	68454
2546	223	35.10.24.2005	Segobang	DESA	68454
2547	223	35.10.24.2006	Pakel	DESA	68454
2548	223	35.10.24.2007	Kluncing	DESA	68454
2549	223	35.10.24.2008	Tamansari	DESA	68454
2550	224	35.10.25.2001	Blimbingsari	DESA	68460
2551	224	35.10.25.2002	Kaotan	DESA	68460
2552	224	35.10.25.2003	Watukebo	DESA	68460
2553	224	35.10.25.2004	Gintangan	DESA	68460
2554	224	35.10.25.2005	Bomo	DESA	68460
2555	224	35.10.25.2006	Patoman	DESA	68460
2556	224	35.10.25.2007	Kaligung	DESA	68460
2557	224	35.10.25.2008	Karangrejo	DESA	68460
2558	224	35.10.25.2009	Badean	DESA	68461
2559	224	35.10.25.2010	Sukojati	DESA	68461
2560	225	35.11.01.2001	Sucolor	DESA	68262
2561	225	35.11.01.2002	Pujer Baru	DESA	68262
2562	225	35.11.01.2003	Tanahwulan	DESA	68262
2563	225	35.11.01.2004	Maesan	DESA	68262
2564	225	35.11.01.2005	Gambangan	DESA	68262
2565	225	35.11.01.2006	Suger Lor	DESA	68262
2566	225	35.11.01.2007	Sumber Pakem	DESA	68262
2567	225	35.11.01.2008	Sumbersari	DESA	68262
2568	225	35.11.01.2009	Sumber Anyar	DESA	68262
2569	225	35.11.01.2010	Penanggungan	DESA	68262
2570	225	35.11.01.2011	Pakuniran	DESA	68262
2571	225	35.11.01.2012	Gunungsari	DESA	68262
2572	226	35.11.02.2001	Sukosari	DESA	68263
2573	226	35.11.02.2002	Karang Melok	DESA	68263
2574	226	35.11.02.2003	Mengen	DESA	68263
2575	226	35.11.02.2004	Kemirian	DESA	68263
2576	226	35.11.02.2005	Tamanan	DESA	68263
2577	226	35.11.02.2006	Wonosuko	DESA	68263
2578	226	35.11.02.2007	Kalianyar	DESA	68263
2579	226	35.11.02.2012	Sumber Kemuning	DESA	68263
2580	226	35.11.02.2014	Sumber Anom	DESA	68263
2581	227	35.11.03.2001	Kembang	DESA	68272
2582	227	35.11.03.2002	Gunosari	DESA	68272
2583	227	35.11.03.2003	Trotosari	DESA	68272
2584	227	35.11.03.2004	Jebung Kidul	DESA	68272
2585	227	35.11.03.2005	Sulek	DESA	68272
2586	227	35.11.03.2006	Tlogosari	DESA	68272
2587	227	35.11.03.2007	Pakisan	DESA	68272
2588	227	35.11.03.2008	Patemon	DESA	68272
2589	227	35.11.03.2009	Jebung Lor	DESA	68272
2590	227	35.11.03.2010	Brambang Darussalam	DESA	68272
2591	228	35.11.04.2001	Sukosari Lor	DESA	68287
2592	228	35.11.04.2002	Nogosari	DESA	68287
2593	228	35.11.04.2003	Pecalongan	DESA	68287
2594	228	35.11.04.2004	Kerang	DESA	68287
2595	229	35.11.05.2001	Alas Sumur	DESA	68271
2596	229	35.11.05.2002	Kejayan	DESA	68271
2597	229	35.11.05.2003	Mangli	DESA	68271
2598	229	35.11.05.2004	Maskuning Kulon	DESA	68271
2599	229	35.11.05.2005	Maskuning Wetan	DESA	68271
2600	229	35.11.05.2006	Mengok	DESA	68271
2601	229	35.11.05.2007	Padasan	DESA	68271
2602	229	35.11.05.2009	Randu Cangkring	DESA	68271
2603	229	35.11.05.2010	Suko Kerto	DESA	68271
2604	229	35.11.05.2011	Sukowono	DESA	68271
2605	229	35.11.05.2012	Sukodono	DESA	68271
2606	230	35.11.06.2002	Tegal Mijin	DESA	68261
2607	230	35.11.06.2003	Pekauman	DESA	68261
2608	230	35.11.06.2004	Sumber Pandan	DESA	68261
2609	230	35.11.06.2005	Wanisodo	DESA	68261
2610	230	35.11.06.2006	Kabuaran	DESA	68261
2611	230	35.11.06.2007	Wonosari	DESA	68261
2612	230	35.11.06.2008	Dadapan	DESA	68261
2613	230	35.11.06.2009	Dawuhan	DESA	68261
2614	230	35.11.06.2010	Taman	DESA	68261
2615	230	35.11.06.2011	Grujugan Kidul	DESA	68261
2616	230	35.11.06.2013	Kejawan	DESA	68261
2617	231	35.11.07.1009	Curahdami	KELURAHAN	68250
2618	231	35.11.07.2001	Jetis	DESA	68250
2619	231	35.11.07.2002	Pakuwesi	DESA	68250
2620	231	35.11.07.2003	Kupang	DESA	68250
2621	231	35.11.07.2004	Petung	DESA	68250
2622	231	35.11.07.2005	Panambangan	DESA	68250
2623	231	35.11.07.2006	Curahpoh	DESA	68250
2624	231	35.11.07.2007	Poncogati	DESA	68250
2625	231	35.11.07.2008	Sumber Suko	DESA	68250
2626	231	35.11.07.2010	Selolembu	DESA	68250
2627	231	35.11.07.2011	Locare	DESA	68250
2628	231	35.11.07.2012	Sumber Salak	DESA	68250
2629	232	35.11.08.1011	Tenggarang	KELURAHAN	68281
2630	232	35.11.08.2001	Kesemek	DESA	68281
2631	232	35.11.08.2002	Lojajar	DESA	68281
2632	232	35.11.08.2003	Pekalangan	DESA	68281
2633	232	35.11.08.2004	Kajar	DESA	68281
2634	232	35.11.08.2005	Sumber Salam	DESA	68281
2635	232	35.11.08.2006	Koncer Kidul	DESA	68281
2636	232	35.11.08.2007	Bataan	DESA	68281
2637	232	35.11.08.2008	Gebang	DESA	68281
2638	232	35.11.08.2009	Dawuhan	DESA	68281
2639	232	35.11.08.2010	Tangsil Kulon	DESA	68281
2640	232	35.11.08.2012	Koncer Darul Aman	DESA	68281
2641	233	35.11.09.2001	Lombok Kulon	DESA	68282
2642	233	35.11.09.2002	Lombok Wetan	DESA	68282
2643	233	35.11.09.2003	Tumpeng	DESA	68282
2644	233	35.11.09.2004	Jumpong	DESA	68282
2645	233	35.11.09.2005	Tangsil Wetan	DESA	68282
2646	233	35.11.09.2006	Pasarejo	DESA	68282
2647	233	35.11.09.2007	Bendoarum	DESA	68282
2648	233	35.11.09.2008	Kapuran	DESA	68282
2649	233	35.11.09.2009	Sumberkalong	DESA	68282
2650	233	35.11.09.2010	Traktakan	DESA	68282
2651	233	35.11.09.2011	Wonosari	DESA	68282
2652	233	35.11.09.2012	Pelalangan	DESA	68282
2653	234	35.11.10.2001	Wonokusumo	DESA	68283
2654	234	35.11.10.2002	Mangli Wetan	DESA	68283
2655	234	35.11.10.2003	Taal	DESA	68283
2656	234	35.11.10.2004	Mrawan	DESA	68283
2657	234	35.11.10.2005	Gunung Anyar	DESA	68283
2658	234	35.11.10.2006	Jurang Sapi	DESA	68283
2659	234	35.11.10.2007	Cindogo	DESA	68283
2660	234	35.11.10.2008	Kalitapen	DESA	68283
2661	234	35.11.10.2009	Tapen	DESA	68283
2662	235	35.11.11.1004	Nangkaan	KELURAHAN	68215
2663	235	35.11.11.1005	Tamansari	KELURAHAN	68216
2664	235	35.11.11.1006	Kademangan	KELURAHAN	68217
2665	235	35.11.11.1007	Dabasah	KELURAHAN	68211
2666	235	35.11.11.1008	Badean	KELURAHAN	68214
2667	235	35.11.11.1009	Kotakulon	KELURAHAN	68213
2668	235	35.11.11.1010	Blindungan	KELURAHAN	68212
2669	235	35.11.11.2001	Pancoran	DESA	68219
2670	235	35.11.11.2002	Sukowiryo	DESA	68219
2671	235	35.11.11.2003	Kembang	DESA	68219
2672	235	35.11.11.2011	Pejaten	DESA	68218
2673	236	35.11.12.2001	Ambulu	DESA	68252
2674	236	35.11.12.2002	Bukor	DESA	68252
2675	236	35.11.12.2003	Sumbermalang	DESA	68252
2676	236	35.11.12.2004	Jambewungu	DESA	68252
2677	236	35.11.12.2005	Gubrih	DESA	68252
2678	236	35.11.12.2006	Ampelan	DESA	68252
2679	236	35.11.12.2007	Jatitamban	DESA	68252
2680	236	35.11.12.2008	Banyuwulu	DESA	68252
2681	236	35.11.12.2009	Jatisari	DESA	68252
2682	236	35.11.12.2010	Glingseran	DESA	68252
2683	236	35.11.12.2011	Banyuputih	DESA	68252
2684	236	35.11.12.2012	Wringin	DESA	68252
2685	236	35.11.12.2013	Sumbercanting	DESA	68252
2686	237	35.11.13.1005	Sekarputih	KELURAHAN	68292
2687	237	35.11.13.2001	Klabang	DESA	68292
2688	237	35.11.13.2002	Mandiro	DESA	68292
2689	237	35.11.13.2003	Tanggulangin	DESA	68292
2690	237	35.11.13.2004	Karanganyar	DESA	68292
2691	237	35.11.13.2006	Tegalampel	DESA	68292
2692	237	35.11.13.2014	Klabang Agung	DESA	68292
2693	237	35.11.13.2015	Purnama	DESA	68292
2694	238	35.11.14.2005	Karang Anyar	DESA	68284
2695	238	35.11.14.2006	Blimbing	DESA	68284
2696	238	35.11.14.2007	Karang Sengon	DESA	68284
2697	238	35.11.14.2008	Wonokerto	DESA	68284
2698	238	35.11.14.2009	Klabang	DESA	68284
2699	238	35.11.14.2010	Klampokan	DESA	68284
2700	238	35.11.14.2011	Sumber Suko	DESA	68284
2701	238	35.11.14.2012	Besuk	DESA	68284
2702	238	35.11.14.2013	Pandak	DESA	68284
2703	238	35.11.14.2014	Leprak	DESA	68284
2704	238	35.11.14.2015	Wonoboyo	DESA	68284
2705	239	35.11.15.2001	Solor	DESA	68286
2706	239	35.11.15.2002	Kladi	DESA	68286
2707	239	35.11.15.2003	Bercak	DESA	68286
2708	239	35.11.15.2004	Suling Wetan	DESA	68286
2709	239	35.11.15.2005	Suling Kulon	DESA	68286
2710	239	35.11.15.2006	Cermee	DESA	68286
2711	239	35.11.15.2007	Ramban Wetan	DESA	68286
2712	239	35.11.15.2008	Grujugan	DESA	68261
2713	239	35.11.15.2009	Ramban Kulon	DESA	68286
2714	239	35.11.15.2010	Bajuran	DESA	68286
2715	239	35.11.15.2011	Jirek Mas	DESA	68286
2716	239	35.11.15.2012	Batu Salang	DESA	68286
2717	239	35.11.15.2013	Palalangan	DESA	68286
2718	239	35.11.15.2014	Batu Ampar	DESA	68286
2719	239	35.11.15.2015	Bercak Asri	DESA	68286
2720	240	35.11.16.2001	Bandilan	DESA	68285
2721	240	35.11.16.2002	Sempol	DESA	68285
2722	240	35.11.16.2003	Tarum	DESA	68285
2723	240	35.11.16.2005	Prajekan Lor	DESA	68285
2724	240	35.11.16.2006	Prajekan Kidul	DESA	68285
2725	240	35.11.16.2007	Cangkring	DESA	68285
2726	240	35.11.16.2008	Walidono	DESA	68285
2727	241	35.11.17.2001	Andungsari	DESA	68253
2728	241	35.11.17.2002	Ardisaeng	DESA	68253
2729	241	35.11.17.2003	Kupang	DESA	68253
2730	241	35.11.17.2004	Gadingsari	DESA	68253
2731	241	35.11.17.2005	Pakem	DESA	68253
2732	241	35.11.17.2006	Sumberdumpyong	DESA	68253
2733	241	35.11.17.2007	Patemon	DESA	68253
2734	241	35.11.17.2008	Petung	DESA	68253
2735	242	35.11.18.2001	Sukorejo	DESA	68289
2736	242	35.11.18.2002	Sumber Gading	DESA	68289
2737	242	35.11.18.2003	Sukosari Kidul	DESA	68289
2738	242	35.11.18.2004	Tegaljati	DESA	68289
2739	242	35.11.18.2005	Rejo Agung	DESA	68289
2740	242	35.11.18.2006	Sumberwringin	DESA	68289
2741	243	35.11.19.2001	Sempol	DESA	68288
2742	243	35.11.19.2002	Kalianyar	DESA	68288
2743	243	35.11.19.2003	Jampit	DESA	68288
2744	243	35.11.19.2004	Kalisat	DESA	68288
2745	243	35.11.19.2005	Kali Gedang	DESA	68288
2746	243	35.11.19.2006	Sumber Rejo	DESA	68288
2747	244	35.11.20.2001	Gadingsari	DESA	68251
2748	244	35.11.20.2002	Sumber Waru	DESA	68251
2749	244	35.11.20.2003	Kembangan	DESA	68251
2750	244	35.11.20.2004	Baratan	DESA	68251
2751	244	35.11.20.2005	Binakal	DESA	68251
2752	244	35.11.20.2006	Jeruksoksok	DESA	68251
2753	244	35.11.20.2007	Sumber Tengah	DESA	68251
2754	244	35.11.20.2008	Bendelan	DESA	68251
2755	245	35.11.21.2001	Taman	DESA	68291
2756	245	35.11.21.2002	Gentong	DESA	68291
2757	245	35.11.21.2003	Kemuningan	DESA	68291
2758	245	35.11.21.2004	Trebungan	DESA	68291
2759	245	35.11.21.2005	Sumberkokap	DESA	68291
2760	245	35.11.21.2006	Paguan	DESA	68291
2761	245	35.11.21.2007	Kretek	DESA	68291
2762	246	35.11.22.2001	Lumutan	DESA	68284
2763	246	35.11.22.2002	Botolinggo	DESA	68284
2764	246	35.11.22.2003	Lanas	DESA	68284
2765	246	35.11.22.2004	Penang	DESA	68285
2766	246	35.11.22.2005	Gayam	DESA	68285
2767	246	35.11.22.2006	Klekehan	DESA	68285
2768	246	35.11.22.2007	Sumber Canting	DESA	68284
2769	246	35.11.22.2008	Gayam Lor	DESA	68285
2770	247	35.11.23.2001	Jambesari	DESA	68263
2771	247	35.11.23.2002	Jambeanom	DESA	68263
2772	247	35.11.23.2003	Pucanganom	DESA	68263
2773	247	35.11.23.2004	Sumberjeruk	DESA	68263
2774	247	35.11.23.2005	Tegalpasir	DESA	68263
2775	247	35.11.23.2006	Pengarang	DESA	68271
2776	247	35.11.23.2007	Grujugan Lor	DESA	68261
2777	247	35.11.23.2008	Pejagan	DESA	68261
2778	247	35.11.23.2009	Sumber Anyar	DESA	68263
2779	248	35.12.01.2001	Pategalan	DESA	68357
2780	248	35.12.01.2002	Semambung	DESA	68357
2781	248	35.12.01.2003	Sumberanyar	DESA	68357
2782	248	35.12.01.2004	Jatibanteng	DESA	68357
2783	248	35.12.01.2005	Curahsuri	DESA	68357
2784	248	35.12.01.2006	Wringinanom	DESA	68357
2785	248	35.12.01.2007	Kembangsari	DESA	68357
2786	248	35.12.01.2008	Patemon	DESA	68357
2787	249	35.12.02.2001	Widoropayung	DESA	68356
2788	249	35.12.02.2002	Sumberejo	DESA	68356
2789	249	35.12.02.2003	Jetis	DESA	68356
2790	249	35.12.02.2004	Blimbing	DESA	68356
2791	249	35.12.02.2005	Langkap	DESA	68356
2792	249	35.12.02.2006	Bloro	DESA	68356
2793	249	35.12.02.2007	Pesisir	DESA	68356
2794	249	35.12.02.2008	Kalimas	DESA	68356
2795	249	35.12.02.2009	Besuki	DESA	68356
2796	249	35.12.02.2010	Demung	DESA	68356
2797	250	35.12.03.2001	Cemara	DESA	68354
2798	250	35.12.03.2002	Mojodungkol	DESA	68354
2799	250	35.12.03.2003	Gunung Malang	DESA	68354
2800	250	35.12.03.2004	Gunung Putri	DESA	68354
2801	250	35.12.03.2005	Suboh	DESA	68354
2802	250	35.12.03.2006	Dawuan	DESA	68354
2803	250	35.12.03.2007	Buduan	DESA	68354
2804	250	35.12.03.2008	Ketah	DESA	68354
2805	251	35.12.04.2001	Alas Bayur	DESA	68353
2806	251	35.12.04.2002	Sumberanyar	DESA	68353
2807	251	35.12.04.2003	Campoan	DESA	68353
2808	251	35.12.04.2004	Trebungan	DESA	68353
2809	251	35.12.04.2005	Sumber Pinang	DESA	68353
2810	251	35.12.04.2006	Selomukti	DESA	68353
2811	251	35.12.04.2007	Mlandingan Kulon	DESA	68353
2812	252	35.12.05.2001	Bugeman	DESA	68352
2813	252	35.12.05.2002	Kendit	DESA	68352
2814	252	35.12.05.2003	Balung	DESA	68352
2815	252	35.12.05.2004	Tambak Ukir	DESA	68352
2816	252	35.12.05.2005	Rajekwesi	DESA	68352
2817	252	35.12.05.2006	Kukusan	DESA	68352
2818	252	35.12.05.2007	Klatakan	DESA	68352
2819	253	35.12.06.2001	Paowan	DESA	68351
2820	253	35.12.06.2002	Sumberkolak	DESA	68351
2821	253	35.12.06.2003	Wringinanom	DESA	68351
2822	253	35.12.06.2004	Kilensari	DESA	68351
2823	253	35.12.06.2005	Peleyan	DESA	68351
2824	253	35.12.06.2006	Alasmalang	DESA	68351
2825	253	35.12.06.2007	Duwet	DESA	68351
2826	253	35.12.06.2008	Gelung	DESA	68351
2827	254	35.12.07.1002	Patokan	KELURAHAN	68312
2828	254	35.12.07.1003	Dawuhan	KELURAHAN	68311
2829	254	35.12.07.2001	Kalibagor	DESA	68314
2830	254	35.12.07.2004	Kotakan	DESA	68313
2831	254	35.12.07.2005	Talkandang	DESA	68315
2832	254	35.12.07.2006	Olean	DESA	68316
2833	255	35.12.08.1002	Ardirejo	KELURAHAN	68321
2834	255	35.12.08.1007	Mimbaan	KELURAHAN	68322
2835	255	35.12.08.2001	Sliwung	DESA	68323
2836	255	35.12.08.2003	Battal	DESA	68323
2837	255	35.12.08.2004	Klampokan	DESA	68323
2838	255	35.12.08.2005	Juglangan	DESA	68323
2839	255	35.12.08.2006	Panji Kidul	DESA	68323
2840	255	35.12.08.2008	Panji Lor	DESA	68323
2841	255	35.12.08.2009	Tokelan	DESA	68323
2842	255	35.12.08.2010	Curah Jeru	DESA	68323
2843	255	35.12.08.2011	Tenggir	DESA	68323
2844	255	35.12.08.2012	Kayu Putih	DESA	68323
2845	256	35.12.09.2001	Tanjung Glugur	DESA	68363
2846	256	35.12.09.2002	Mangaran	DESA	68363
4913	394	35.19.05.2002	Kepel	DESA	63182
2847	256	35.12.09.2003	Tanjung Kamal	DESA	68363
2848	256	35.12.09.2004	Semiring	DESA	68363
2849	256	35.12.09.2005	Tanjung Pecinan	DESA	68363
2850	256	35.12.09.2006	Trebungan	DESA	68363
2851	257	35.12.10.2001	Kandang	DESA	68362
2852	257	35.12.10.2002	Curah Cottok	DESA	68362
2853	257	35.12.10.2003	Peleyan	DESA	68362
2854	257	35.12.10.2004	Wonokoyo	DESA	68362
2855	257	35.12.10.2005	Seletreng	DESA	68362
2856	257	35.12.10.2006	Landangan	DESA	68362
2857	257	35.12.10.2007	Kapongan	DESA	68362
2858	257	35.12.10.2008	Kesambirampak	DESA	68362
2859	257	35.12.10.2009	Gebangan	DESA	68362
2860	257	35.12.10.2010	Pokaan	DESA	68362
2861	258	35.12.11.2001	Kayumas	DESA	68371
2862	258	35.12.11.2002	Bayeman	DESA	68371
2863	258	35.12.11.2003	Ketowan	DESA	68371
2864	258	35.12.11.2004	Kedungdowo	DESA	68371
2865	258	35.12.11.2005	Jatisari	DESA	68371
2866	258	35.12.11.2006	Curah Tatal	DESA	68371
2867	258	35.12.11.2007	Arjasa	DESA	68371
2868	258	35.12.11.2008	Lamongan	DESA	68371
2869	259	35.12.12.2001	Sopet	DESA	68372
2870	259	35.12.12.2002	Curah Kalak	DESA	68372
2871	259	35.12.12.2003	Palangan	DESA	68372
2872	259	35.12.12.2004	Jangkar	DESA	68372
2873	259	35.12.12.2005	Gadingan	DESA	68372
2874	259	35.12.12.2006	Kumbangsari	DESA	68372
2875	259	35.12.12.2007	Pesanggrahan	DESA	68372
2876	259	35.12.12.2008	Agel	DESA	68372
2877	260	35.12.13.2001	Kedunglo	DESA	68373
2878	260	35.12.13.2002	Bantal	DESA	68373
2879	260	35.12.13.2003	Awar-awar	DESA	68373
2880	260	35.12.13.2004	Perante	DESA	68373
2881	260	35.12.13.2005	Trigonco	DESA	68373
2882	260	35.12.13.2006	Kertosari	DESA	68373
2883	260	35.12.13.2007	Mojosari	DESA	68373
2884	260	35.12.13.2008	Asembagus	DESA	68373
2885	260	35.12.13.2009	Gudang	DESA	68373
2886	260	35.12.13.2010	Wringin Anom	DESA	68373
2887	261	35.12.14.2001	Wonorejo	DESA	68374
2888	261	35.12.14.2002	Sumberanyar	DESA	68374
2889	261	35.12.14.2003	Sumberejo	DESA	68374
2890	261	35.12.14.2004	Banyuputih	DESA	68374
2891	261	35.12.14.2005	Sumberwaru	DESA	68374
2892	262	35.12.15.2001	Tamankursi	DESA	68355
2893	262	35.12.15.2002	Sumberargo	DESA	68355
2894	262	35.12.15.2003	Tamansari	DESA	68355
2895	262	35.12.15.2004	Kalirejo	DESA	68355
2896	262	35.12.15.2005	Baderan	DESA	68355
2897	262	35.12.15.2006	Alastengah	DESA	68355
2898	262	35.12.15.2007	Taman	DESA	68355
2899	262	35.12.15.2008	Tlogosari	DESA	68355
2900	262	35.12.15.2009	Plalangan	DESA	68355
2901	263	35.12.16.2001	Lubawang	DESA	68359
2902	263	35.12.16.2002	Kalisari	DESA	68359
2903	263	35.12.16.2003	Tepos	DESA	68359
2904	263	35.12.16.2004	Selobanteng	DESA	68359
2905	263	35.12.16.2005	Banyuglugur	DESA	68359
2906	263	35.12.16.2006	Telempong	DESA	68359
2907	263	35.12.16.2007	Kalianget	DESA	68359
2908	264	35.12.17.2001	Patemon	DESA	68358
2909	264	35.12.17.2002	Sumbertengah	DESA	68358
2910	264	35.12.17.2003	Selowogo	DESA	68358
2911	264	35.12.17.2004	Mlandingan Wetan	DESA	68358
2912	264	35.12.17.2005	Bungatan	DESA	68358
2913	264	35.12.17.2006	Bletok	DESA	68358
2914	264	35.12.17.2007	Pasir Putih	DESA	68358
2915	265	35.13.01.2001	Ngadisari	DESA	67254
2916	265	35.13.01.2002	Wonotoro	DESA	67254
2917	265	35.13.01.2003	Jetak	DESA	67254
2918	265	35.13.01.2004	Ngadas	DESA	67254
2919	265	35.13.01.2005	Ngadirejo	DESA	67254
2920	265	35.13.01.2006	Sariwani	DESA	67254
2921	265	35.13.01.2007	Wonokerto	DESA	67254
2922	265	35.13.01.2008	Sapikerep	DESA	67254
2923	265	35.13.01.2009	Sukapura	DESA	67254
2924	265	35.13.01.2010	Pakel	DESA	67254
2925	265	35.13.01.2011	Kedasih	DESA	67254
2926	265	35.13.01.2012	Ngepung	DESA	67254
2927	266	35.13.02.2001	Ledokombo	DESA	67263
2928	266	35.13.02.2002	Pandansari	DESA	67263
2929	266	35.13.02.2003	Sumber	DESA	67263
2930	266	35.13.02.2004	Wonokerso	DESA	67263
2931	266	35.13.02.2005	Gemito	DESA	67263
2932	266	35.13.02.2006	Tukul	DESA	67263
2933	266	35.13.02.2007	Sumberanom	DESA	67263
2934	266	35.13.02.2008	Cepoko	DESA	67263
2935	266	35.13.02.2009	Remba'an	DESA	67263
2936	267	35.13.03.2001	Wonoasri	DESA	67262
2937	267	35.13.03.2002	Jatisari	DESA	67262
2938	267	35.13.03.2003	Kedawung	DESA	67262
2939	267	35.13.03.2004	Karangrejo	DESA	67262
2940	267	35.13.03.2005	Resongo	DESA	67262
2941	267	35.13.03.2006	Menyono	DESA	67262
2942	267	35.13.03.2007	Wringinanom	DESA	67262
2943	268	35.13.04.2001	Gunungtugel	DESA	67261
2944	268	35.13.04.2002	Kedungrejo	DESA	67261
2945	268	35.13.04.2003	Patokan	DESA	67261
2946	268	35.13.04.2004	Bantaran	DESA	67261
2947	268	35.13.04.2005	Legundi	DESA	67261
2948	268	35.13.04.2006	Tempuran	DESA	67261
2949	268	35.13.04.2007	Kropak	DESA	67261
2950	268	35.13.04.2008	Besuk	DESA	67283
2951	268	35.13.04.2009	Kramatagung	DESA	67261
2952	268	35.13.04.2010	Karanganyar	DESA	67261
2953	269	35.13.05.2001	Malasankulon	DESA	67273
2954	269	35.13.05.2002	Tigasan Wetan	DESA	67273
2955	269	35.13.05.2003	Tigasan Kulon	DESA	67273
2956	269	35.13.05.2004	Pondok Wuluh	DESA	67273
2957	269	35.13.05.2005	Leces	DESA	67273
2958	269	35.13.05.2006	Sumberkedawung	DESA	67273
2959	269	35.13.05.2007	Kerpangan	DESA	67273
2960	269	35.13.05.2008	Clarak	DESA	67273
2961	269	35.13.05.2009	Jorongan	DESA	67273
2962	269	35.13.05.2010	Warujinggo	DESA	67273
2963	270	35.13.06.2001	Sentulan	DESA	67275
2964	270	35.13.06.2002	Gadingkulon	DESA	67275
2965	270	35.13.06.2003	Klenangkidul	DESA	67275
2966	270	35.13.06.2004	Klenanglor	DESA	67275
2967	270	35.13.06.2005	Alassapi	DESA	67275
2968	270	35.13.06.2006	Pendil	DESA	67275
2969	270	35.13.06.2007	Tarokan	DESA	67275
2970	270	35.13.06.2008	Liprak Wetan	DESA	67275
2971	270	35.13.06.2009	Liprak Kidul	DESA	67275
2972	270	35.13.06.2010	Liprak Kulon	DESA	67275
2973	270	35.13.06.2011	Banyuanyar Tengah	DESA	67275
2974	270	35.13.06.2012	Banyuanyar Kidul	DESA	67275
2975	270	35.13.06.2013	Gununggeni	DESA	67275
2976	270	35.13.06.2014	Blado Wetan	DESA	67275
2977	271	35.13.07.2001	Andungbiru	DESA	67287
2978	271	35.13.07.2002	Tlogoargo	DESA	67287
2979	271	35.13.07.2003	Andungsari	DESA	67287
2980	271	35.13.07.2004	Tlogosari	DESA	67287
2981	271	35.13.07.2005	Ranugedang	DESA	67287
2982	271	35.13.07.2006	Tiris	DESA	67287
2983	271	35.13.07.2007	Segaran	DESA	67287
2984	271	35.13.07.2008	Ranuagung	DESA	67287
2985	271	35.13.07.2009	Jangkang	DESA	67287
2986	271	35.13.07.2010	Wedusan	DESA	67287
2987	271	35.13.07.2011	Racek	DESA	67287
2988	271	35.13.07.2012	Pesawahan	DESA	67287
2989	271	35.13.07.2013	Pedagangan	DESA	67287
2990	271	35.13.07.2014	Rejing	DESA	67287
2991	271	35.13.07.2015	Tegalwatu	DESA	67287
2992	271	35.13.07.2016	Tuluparari	DESA	67287
2993	272	35.13.08.2001	Sumberduren	DESA	67288
2994	272	35.13.08.2002	Roto	DESA	67288
2995	272	35.13.08.2003	Kertosuko	DESA	67288
2996	272	35.13.08.2004	Tambelang	DESA	67288
2997	272	35.13.08.2005	Betek	DESA	67288
2998	272	35.13.08.2006	Krucil	DESA	67288
2999	272	35.13.08.2007	Guyangan	DESA	67288
3000	272	35.13.08.2008	Watupanjang	DESA	67288
3001	272	35.13.08.2009	Bermi	DESA	67288
3002	272	35.13.08.2010	Kalianan	DESA	67288
3003	272	35.13.08.2011	Plaosan	DESA	67288
3004	272	35.13.08.2012	Pandanaras	DESA	67288
3005	272	35.13.08.2013	Seneng	DESA	67288
3006	272	35.13.08.2014	Krobungan	DESA	67288
3007	273	35.13.09.2001	Batur	DESA	67292
3008	273	35.13.09.2002	Betek Taman	DESA	67292
3009	273	35.13.09.2003	Sentul	DESA	67292
3010	273	35.13.09.2004	Dandang	DESA	67292
3011	273	35.13.09.2005	Kertosono	DESA	67292
3012	273	35.13.09.2006	Prasi	DESA	67292
3013	273	35.13.09.2007	Duren	DESA	67292
3014	273	35.13.09.2008	Renteng	DESA	67292
3015	273	35.13.09.2009	Bulupadak	DESA	67292
3016	273	35.13.09.2010	Keben	DESA	67292
3017	273	35.13.09.2011	Gadingwetan	DESA	67292
3018	273	35.13.09.2012	Wangkal	DESA	67292
3019	273	35.13.09.2013	Nogosaren	DESA	67292
3020	273	35.13.09.2014	Mojolegi	DESA	67292
3021	273	35.13.09.2015	Sumbersecang	DESA	67292
3022	273	35.13.09.2016	Condong	DESA	67292
3023	273	35.13.09.2017	Jurangjero	DESA	67292
3024	273	35.13.09.2018	Kaliancar	DESA	67292
3025	273	35.13.09.2019	Ranuwurung	DESA	67292
3026	274	35.13.10.2001	Ranon	DESA	67290
3027	274	35.13.10.2002	Kedungsumur	DESA	67290
3028	274	35.13.10.2003	Gunggungan Kidul	DESA	67290
3029	274	35.13.10.2004	Gunggungan Lor	DESA	67290
3030	274	35.13.10.2005	Petemon Kulon	DESA	67290
3031	274	35.13.10.2006	Pakuniran	DESA	67290
3032	274	35.13.10.2007	Alaspandan	DESA	67290
3033	274	35.13.10.2008	Sumberkembar	DESA	67290
3034	274	35.13.10.2009	Sogaan	DESA	67290
3035	274	35.13.10.2010	Glagah	DESA	67290
3036	274	35.13.10.2011	Bucor Kulon	DESA	67290
3037	274	35.13.10.2012	Bucor Wetan	DESA	67290
3038	274	35.13.10.2013	Bimo	DESA	67290
3039	274	35.13.10.2014	Kertonegoro	DESA	67290
3040	274	35.13.10.2015	Gondosuli	DESA	67290
3041	274	35.13.10.2016	Kalidandan	DESA	67290
3042	274	35.13.10.2017	Blimbing	DESA	67290
3043	275	35.13.11.2001	Sumber Centeng	DESA	67293
3044	275	35.13.11.2002	Sambirampak Kidul	DESA	67293
3045	275	35.13.11.2003	Sidomulyo	DESA	67293
3046	275	35.13.11.2004	Tambakukir	DESA	67293
3047	275	35.13.11.2005	Curahtemu	DESA	67293
3048	275	35.13.11.2006	Sidorejo	DESA	67293
3049	275	35.13.11.2007	Sambirampak Lor	DESA	67293
3050	275	35.13.11.2008	Kedungrejoso	DESA	67293
3051	275	35.13.11.2009	Talkandang	DESA	67293
3052	275	35.13.11.2010	Triwungan	DESA	67293
3053	275	35.13.11.2011	Sukorejo	DESA	67293
3054	275	35.13.11.2012	Pasembon	DESA	67293
3055	275	35.13.11.2013	Kotaanyar	DESA	67293
3056	276	35.13.12.2001	Jabungsisir	DESA	67291
3057	276	35.13.12.2002	Jabungcandi	DESA	67291
3058	276	35.13.12.2003	Jabung Wetan	DESA	67291
3059	276	35.13.12.2004	Kalikajar Kulon	DESA	67291
3060	276	35.13.12.2005	Kalikajar Wetan	DESA	67291
3061	276	35.13.12.2006	Pandean	DESA	67291
3062	276	35.13.12.2007	Alastengah	DESA	67291
3063	276	35.13.12.2008	Sidodadi	DESA	67291
3064	276	35.13.12.2009	Randumerak	DESA	67291
3065	276	35.13.12.2010	Randutatah	DESA	67291
3066	276	35.13.12.2011	Karanganyar	DESA	67291
3067	276	35.13.12.2012	Plampang	DESA	67291
3068	276	35.13.12.2013	Petunjungan	DESA	67291
3069	276	35.13.12.2014	Taman	DESA	67291
3070	276	35.13.12.2015	Paiton	DESA	67291
3071	276	35.13.12.2016	Sukodadi	DESA	67291
3072	276	35.13.12.2017	Podokkelor	DESA	67291
3073	276	35.13.12.2018	Sumberanyar	DESA	67291
3074	276	35.13.12.2019	Sumberejo	DESA	67291
3075	276	35.13.12.2020	Bhinor	DESA	67291
3076	277	35.13.13.2001	Bago	DESA	67283
3077	277	35.13.13.2002	Kecik	DESA	67283
3078	277	35.13.13.2003	Alasnyiur	DESA	67283
3079	277	35.13.13.2004	Sindetlami	DESA	67283
3080	277	35.13.13.2005	Jambangan	DESA	67283
3081	277	35.13.13.2006	Klampokan	DESA	67283
3082	277	35.13.13.2007	Matekan	DESA	67283
3083	277	35.13.13.2008	Krampilan	DESA	67283
3084	277	35.13.13.2009	Besukagung	DESA	67283
3085	277	35.13.13.2010	Besukkidul	DESA	67283
3086	277	35.13.13.2011	Sumurdalam	DESA	67283
3087	277	35.13.13.2012	Sindetanyar	DESA	67283
3088	277	35.13.13.2013	Randujalak	DESA	67283
3089	277	35.13.13.2014	Alastengah	DESA	67283
3090	277	35.13.13.2015	Alaskandang	DESA	67283
3091	277	35.13.13.2016	Alassumurlor	DESA	67283
3092	277	35.13.13.2017	Sumberan	DESA	67283
3093	278	35.13.14.1003	Semampir	KELURAHAN	67282
3094	278	35.13.14.1005	Sidomukti	KELURAHAN	67282
3095	278	35.13.14.1007	Kraksaan Wetan	KELURAHAN	67282
3096	278	35.13.14.1008	Kandangjati Kulon	KELURAHAN	67282
3097	278	35.13.14.1017	Patokan	KELURAHAN	67282
3098	278	35.13.14.2001	Kregenan	DESA	67282
3099	278	35.13.14.2002	Rondokuning	DESA	67282
3100	278	35.13.14.2004	Bulu	DESA	67282
3101	278	35.13.14.2006	Rangkang	DESA	67282
3102	278	35.13.14.2009	Kandang Jati Wetan	DESA	67282
3103	278	35.13.14.2010	Alassumur Kulon	DESA	67282
3104	278	35.13.14.2011	Sumberlele	DESA	67282
3105	278	35.13.14.2012	Tamansari	DESA	67282
3106	278	35.13.14.2013	Asembakor	DESA	67282
3107	278	35.13.14.2014	Kebonagung	DESA	67282
3108	278	35.13.14.2015	Sidopekso	DESA	67282
3109	278	35.13.14.2016	Kalibuntu	DESA	67282
3110	278	35.13.14.2018	Asembagus	DESA	67282
3111	279	35.13.15.2001	Temenggungan	DESA	67284
3112	279	35.13.15.2002	Patemon	DESA	67284
3113	279	35.13.15.2003	Jatiurip	DESA	67284
3114	279	35.13.15.2004	Opo Opo	DESA	67284
3115	279	35.13.15.2005	Kamalkuning	DESA	67284
3116	279	35.13.15.2006	Tanjungsari	DESA	67284
3117	279	35.13.15.2007	Krejengan	DESA	67284
3118	279	35.13.15.2008	Sentong	DESA	67284
3119	279	35.13.15.2009	Sumberkatimoho	DESA	67284
3120	279	35.13.15.2010	Karangren	DESA	67284
3121	279	35.13.15.2011	Rawan	DESA	67284
3122	279	35.13.15.2012	Seboro	DESA	67284
3123	279	35.13.15.2013	Kedungcaluk	DESA	67284
3124	279	35.13.15.2014	Widoro	DESA	67284
3125	279	35.13.15.2015	Gebangan	DESA	67284
3126	279	35.13.15.2016	Duwuhan	DESA	67284
3127	279	35.13.15.2017	Soka'an	DESA	67284
3128	280	35.13.16.2001	Selogudig Kulon	DESA	67281
3129	280	35.13.16.2002	Selogudig Wetan	DESA	67281
3130	280	35.13.16.2003	Ketompen	DESA	67281
3131	280	35.13.16.2004	Karangbong	DESA	67281
3132	280	35.13.16.2005	Karangpranti	DESA	67281
3133	280	35.13.16.2006	Gejugan	DESA	67281
3134	280	35.13.16.2007	Karanggeger	DESA	67281
3135	280	35.13.16.2008	Tanjung	DESA	67281
3136	280	35.13.16.2009	Pejarakan Kulon	DESA	67281
3137	280	35.13.16.2010	Sukokerto	DESA	67281
3138	280	35.13.16.2011	Sukomulyo	DESA	67281
3139	280	35.13.16.2012	Penambangan	DESA	67281
3140	281	35.13.17.2001	Brabe	DESA	67276
3141	281	35.13.17.2002	Gerongan	DESA	67276
3142	281	35.13.17.2003	Maron Kidul	DESA	67276
3143	281	35.13.17.2004	Sumberdawe	DESA	67276
3144	281	35.13.17.2005	Sumberpoh	DESA	67276
3145	281	35.13.17.2006	Kedungsari	DESA	67276
3146	281	35.13.17.2007	Maron Kulon	DESA	67276
3147	281	35.13.17.2008	Maron Wetan	DESA	67276
3148	281	35.13.17.2009	Brani Kulon	DESA	67276
3149	281	35.13.17.2010	Satreyan	DESA	67276
3150	281	35.13.17.2011	Brani Wetan	DESA	67276
3151	281	35.13.17.2012	Puspan	DESA	67276
3152	281	35.13.17.2013	Wonorejo	DESA	67276
3153	281	35.13.17.2014	Brumbungan Kidul	DESA	67276
3154	281	35.13.17.2015	Pegalangan Kidul	DESA	67276
3155	281	35.13.17.2016	Suko	DESA	67276
3156	281	35.13.17.2017	Ganting Kulon	DESA	67276
3157	281	35.13.17.2018	Ganting Wetan	DESA	67276
3158	282	35.13.18.2001	Brumbungan Lor	DESA	67272
3159	282	35.13.18.2002	Jatiadi	DESA	67272
3160	282	35.13.18.2003	Klaseman	DESA	67272
3161	282	35.13.18.2004	Pesisir	DESA	67272
3162	282	35.13.18.2005	Bulang	DESA	67272
3163	282	35.13.18.2006	Randupitu	DESA	67272
3164	282	35.13.18.2007	Pikatan	DESA	67272
3165	282	35.13.18.2008	Sebaung	DESA	67272
3166	282	35.13.18.2009	Sumberkerang	DESA	67272
3167	282	35.13.18.2010	Banyuanyar Lor	DESA	67272
3168	282	35.13.18.2011	Curahsawo	DESA	67272
3169	282	35.13.18.2012	Pajurangan	DESA	67272
3170	282	35.13.18.2013	Gending	DESA	67272
4914	394	35.19.05.2003	Bodag	DESA	63182
3171	283	35.13.19.2001	Watuwungkuk	DESA	67271
3172	283	35.13.19.2002	Sumbersuko	DESA	67271
3173	283	35.13.19.2003	Sumberagung	DESA	67271
3174	283	35.13.19.2004	Ngepoh	DESA	67271
3175	283	35.13.19.2005	Mrangonlawang	DESA	67271
3176	283	35.13.19.2006	Sekarkare	DESA	67271
3177	283	35.13.19.2007	Tamansari	DESA	67271
3178	283	35.13.19.2008	Tegalrejo	DESA	67271
3179	283	35.13.19.2009	Kalirejo	DESA	67271
3180	283	35.13.19.2010	Kedungdalem	DESA	67271
3181	283	35.13.19.2011	Kalisalam	DESA	67271
3182	283	35.13.19.2012	Randuputih	DESA	67271
3183	283	35.13.19.2013	Dringu	DESA	67271
3184	283	35.13.19.2014	Pabean	DESA	67271
3185	284	35.13.20.2001	Malesanwetan	DESA	67274
3186	284	35.13.20.2002	Gunungbekel	DESA	67274
3187	284	35.13.20.2003	Tegalsono	DESA	67274
3188	284	35.13.20.2004	Bulujarankidul	DESA	67274
3189	284	35.13.20.2005	Bulujaranlor	DESA	67274
3190	284	35.13.20.2006	Paras	DESA	67274
3191	284	35.13.20.2007	Tegalsiwalan	DESA	67274
3192	284	35.13.20.2008	Banjarsawah	DESA	67274
3193	284	35.13.20.2009	Sumberbulu	DESA	67274
3194	284	35.13.20.2010	Sumberkledung	DESA	67274
3195	284	35.13.20.2011	Bladokulon	DESA	67274
3196	284	35.13.20.2012	Tegalmojo	DESA	67274
3197	285	35.13.21.2001	Sumberbendo	DESA	67251
3198	285	35.13.21.2002	Jangur	DESA	67251
3199	285	35.13.21.2003	Muneng	DESA	67251
3200	285	35.13.21.2004	Muneng Kidul	DESA	67251
3201	285	35.13.21.2005	Pohsangit Leres	DESA	67251
3202	285	35.13.21.2006	Laweyan	DESA	67251
3203	285	35.13.21.2007	Sumurmati	DESA	67251
3204	285	35.13.21.2008	Mentor	DESA	67251
3205	285	35.13.21.2009	Ambulu	DESA	67251
3206	285	35.13.21.2010	Banjarsari	DESA	67251
3207	285	35.13.21.2011	Lemah Kembar	DESA	67251
3208	285	35.13.21.2012	Pesisir	DESA	67251
3209	285	35.13.21.2013	Gili Ketapang	DESA	67251
3210	286	35.13.22.2001	Sumberkare	DESA	67253
3211	286	35.13.22.2002	Patalan	DESA	67253
3212	286	35.13.22.2003	Jrebeng	DESA	67253
3213	286	35.13.22.2004	Wonorejo	DESA	67253
3214	286	35.13.22.2005	Tunggak Ceme	DESA	67253
3215	286	35.13.22.2006	Pohsangit Tengah	DESA	67253
3216	286	35.13.22.2007	Pohsangit Lor	DESA	67253
3217	286	35.13.22.2008	Pohsangit Ngisor	DESA	67253
3218	286	35.13.22.2009	Sepuhgembol	DESA	67253
3219	286	35.13.22.2010	Kareng Kidul	DESA	67253
3220	286	35.13.22.2011	Kedungsupit	DESA	67253
3221	287	35.13.23.2001	Sumberrejo	DESA	67252
3222	287	35.13.23.2002	Sumendi	DESA	67252
3223	287	35.13.23.2003	Bayeman	DESA	67252
3224	287	35.13.23.2004	Dungun	DESA	67252
3225	287	35.13.23.2005	Curahdringu	DESA	67252
3226	287	35.13.23.2006	Wringinanom	DESA	67252
3227	287	35.13.23.2007	Sumberkramat	DESA	67252
3228	287	35.13.23.2008	Tongas Wetan	DESA	67252
3229	287	35.13.23.2009	Pamatan	DESA	67252
3230	287	35.13.23.2010	Klampok	DESA	67252
3231	287	35.13.23.2011	Tongas Kulon	DESA	67252
3232	287	35.13.23.2012	Curahtulis	DESA	67252
3233	287	35.13.23.2013	Tambakrejo	DESA	67252
3234	287	35.13.23.2014	Tanjungrejo	DESA	67252
3235	288	35.13.24.2001	Sapih	DESA	67255
3236	288	35.13.24.2002	Negororejo	DESA	67255
3237	288	35.13.24.2003	Branggah	DESA	67255
3238	288	35.13.24.2004	Lambangkuning	DESA	67255
3239	288	35.13.24.2005	Wonogoro	DESA	67255
3240	288	35.13.24.2006	Palangbesi	DESA	67255
3241	288	35.13.24.2007	Boto	DESA	67255
3242	288	35.13.24.2008	Lumbang	DESA	67255
3243	288	35.13.24.2009	Tandonsentul	DESA	67255
3244	288	35.13.24.2010	Purut	DESA	67255
3245	289	35.14.01.2001	Gerbo	DESA	67163
3246	289	35.14.01.2002	Dawuhansengon	DESA	67163
3247	289	35.14.01.2003	Lebakrejo	DESA	67163
3248	289	35.14.01.2004	Cowek	DESA	67163
3249	289	35.14.01.2005	Purwodadi	DESA	67163
3250	289	35.14.01.2006	Parerejo	DESA	67163
3251	289	35.14.01.2007	Gajahrejo	DESA	67163
3252	289	35.14.01.2008	Sentul	DESA	67163
3253	289	35.14.01.2009	Jatisari	DESA	67163
3254	289	35.14.01.2010	Tambaksari	DESA	67163
3255	289	35.14.01.2011	Pucangsari	DESA	67163
3256	289	35.14.01.2012	Semut	DESA	67163
3257	289	35.14.01.2013	Capang	DESA	67163
3258	290	35.14.02.2001	Ngadirejo	DESA	67165
3259	290	35.14.02.2002	Blarang	DESA	67165
3260	290	35.14.02.2003	Kayukebek	DESA	67165
3261	290	35.14.02.2004	Andonosari	DESA	67165
3262	290	35.14.02.2005	Wonosari	DESA	67165
3263	290	35.14.02.2006	Gendro	DESA	67165
3264	290	35.14.02.2007	Tlogosari	DESA	67165
3265	290	35.14.02.2008	Tutur	DESA	67165
3266	290	35.14.02.2009	Pungging	DESA	67165
3267	290	35.14.02.2010	Kalipucang	DESA	67165
3268	290	35.14.02.2011	Sumberpitu	DESA	67165
3269	290	35.14.02.2012	Ngembal	DESA	67165
3270	291	35.14.03.2001	Kemiri	DESA	67176
3271	291	35.14.03.2002	Janjangwulung	DESA	67176
3272	291	35.14.03.2003	Palangsari	DESA	67176
3273	291	35.14.03.2004	Puspo	DESA	67176
3274	291	35.14.03.2005	Jimbaran	DESA	67176
3275	291	35.14.03.2006	Pusungmalang	DESA	67176
3276	291	35.14.03.2007	Keduwung	DESA	67176
3277	292	35.14.04.2001	Wonorejo	DESA	67183
3278	292	35.14.04.2002	Banjarimbo	DESA	67183
3279	292	35.14.04.2003	Welulang	DESA	67183
3280	292	35.14.04.2004	Watulumbung	DESA	67183
3281	292	35.14.04.2005	Panditan	DESA	67183
3282	292	35.14.04.2006	Bulukandang	DESA	67183
3283	292	35.14.04.2007	Lumbang	DESA	67183
3284	292	35.14.04.2008	Pancur	DESA	67183
3285	292	35.14.04.2009	Kronto	DESA	67183
3286	292	35.14.04.2010	Karangasem	DESA	67183
3287	292	35.14.04.2011	Cukurguling	DESA	67183
3288	292	35.14.04.2012	Karangjati	DESA	67183
3289	293	35.14.05.2001	Ngantungan	DESA	67175
3290	293	35.14.05.2002	Galih	DESA	67175
3291	293	35.14.05.2003	Petung	DESA	67175
3292	293	35.14.05.2004	Klakah	DESA	67175
3293	293	35.14.05.2005	Sibon	DESA	67175
3294	293	35.14.05.2006	Mangguan	DESA	67175
3295	293	35.14.05.2007	Ampelsari	DESA	67175
3296	293	35.14.05.2008	Tempuran	DESA	67175
3297	293	35.14.05.2009	Sapulante	DESA	67175
3298	293	35.14.05.2010	Pohgedang	DESA	67175
3299	293	35.14.05.2011	Pasrepan	DESA	67175
3300	293	35.14.05.2012	Rejosalam	DESA	67175
3301	293	35.14.05.2013	Cengkrong	DESA	67175
3302	293	35.14.05.2014	Lemahbang	DESA	67175
3303	293	35.14.05.2015	Tambakrejo	DESA	67175
3304	293	35.14.05.2016	Pohgading	DESA	67175
3305	293	35.14.05.2017	Jogorepuh	DESA	67175
3306	294	35.14.06.1024	Kejayan	KELURAHAN	67172
3307	294	35.14.06.2001	Oro-Oro Pule	DESA	67172
3308	294	35.14.06.2002	Kedung Pengaron	DESA	67172
3309	294	35.14.06.2003	Benerwojo	DESA	67172
3310	294	35.14.06.2004	Cobanjoyo	DESA	67172
3311	294	35.14.06.2005	Kepuh	DESA	67172
3312	294	35.14.06.2006	Lorokan	DESA	67172
3313	294	35.14.06.2007	Klangrong	DESA	67172
3314	294	35.14.06.2008	Linggo	DESA	67172
3315	294	35.14.06.2009	Ambal-Ambil	DESA	67172
3316	294	35.14.06.2010	Kedemungan	DESA	67172
3317	294	35.14.06.2011	Wrati	DESA	67172
3318	294	35.14.06.2012	Pacarkeling	DESA	67172
3319	294	35.14.06.2013	Luwuk	DESA	67172
3320	294	35.14.06.2014	Sumbersuko	DESA	67172
3321	294	35.14.06.2015	Sumber Banteng	DESA	67172
3322	294	35.14.06.2016	Kurung	DESA	67172
3323	294	35.14.06.2017	Tanggulangin	DESA	67172
3324	294	35.14.06.2018	Randugong	DESA	67172
3325	294	35.14.06.2019	Wangkal Wetan	DESA	67172
3326	294	35.14.06.2020	Klinter	DESA	67172
3327	294	35.14.06.2021	Tundosoro	DESA	67172
3328	294	35.14.06.2022	Ketangirejo	DESA	67172
3329	294	35.14.06.2023	Patebon	DESA	67172
3330	294	35.14.06.2025	Sladi	DESA	67172
3331	295	35.14.07.2001	Karangmenggah	DESA	67173
3332	295	35.14.07.2002	Karang Jatianyar	DESA	67173
3333	295	35.14.07.2003	Pakijangan	DESA	67173
3334	295	35.14.07.2004	Cobanblimbing	DESA	67173
3335	295	35.14.07.2005	Wonorejo	DESA	67173
3336	295	35.14.07.2006	Wonosari	DESA	67173
3337	295	35.14.07.2007	Tamansari	DESA	67173
3338	295	35.14.07.2008	Jatigunting	DESA	67173
3339	295	35.14.07.2009	Rebono	DESA	67173
3340	295	35.14.07.2010	Karangsono	DESA	67173
3341	295	35.14.07.2011	Kendangdukuh	DESA	67173
3342	295	35.14.07.2012	Karangasem	DESA	67173
3343	295	35.14.07.2013	Kluwut	DESA	67173
3344	295	35.14.07.2014	Sambisirah	DESA	67173
3345	295	35.14.07.2015	Lebaksari	DESA	67173
3346	296	35.14.08.1006	Purwosari	KELURAHAN	67162
3347	296	35.14.08.2001	Sumberrejo	DESA	67162
3348	296	35.14.08.2002	Sekarmojo	DESA	67162
3349	296	35.14.08.2003	Tejowangi	DESA	67162
3350	296	35.14.08.2004	Kertosari	DESA	67162
3351	296	35.14.08.2005	Martopuro	DESA	67162
3352	296	35.14.08.2007	Sengonagung	DESA	67162
3353	296	35.14.08.2008	Pager	DESA	67162
3354	296	35.14.08.2009	Cendono	DESA	67162
3355	296	35.14.08.2010	Karangrejo	DESA	67162
3356	296	35.14.08.2011	Sumbersuko	DESA	67162
3357	296	35.14.08.2012	Pucangsari	DESA	67162
3358	296	35.14.08.2013	Kayoman	DESA	67162
3359	296	35.14.08.2014	Sukodermo	DESA	67162
3360	296	35.14.08.2015	Bakalan	DESA	67162
3361	297	35.14.09.2001	Gunting	DESA	67161
3362	297	35.14.09.2002	Pakukerto	DESA	67161
3363	297	35.14.09.2003	Glagahsari	DESA	67161
3364	297	35.14.09.2004	Sukorejo	DESA	67161
3365	297	35.14.09.2005	Karangsono	DESA	67161
3366	297	35.14.09.2006	Sebandung	DESA	67161
3367	297	35.14.09.2007	Dukuhsari	DESA	67161
3368	297	35.14.09.2008	Lecari	DESA	67161
3369	297	35.14.09.2009	Lemahbang	DESA	67161
3370	297	35.14.09.2010	Ngadimulyo	DESA	67161
3371	297	35.14.09.2011	Tanjungarum	DESA	67161
3372	297	35.14.09.2012	Suwayuwo	DESA	67161
3373	297	35.14.09.2013	Mojotengah	DESA	67161
3374	297	35.14.09.2014	Kalirejo	DESA	67161
3375	297	35.14.09.2015	Candibinangun	DESA	67161
3376	297	35.14.09.2016	Kenduruan	DESA	67161
3377	297	35.14.09.2017	Sukorame	DESA	67161
3378	297	35.14.09.2018	Curahrejo	DESA	67161
3379	297	35.14.09.2019	Wonokerto	DESA	67161
3380	298	35.14.10.1007	Ledug	KELURAHAN	67157
3381	298	35.14.10.1008	Pecalukan	KELURAHAN	67157
3382	298	35.14.10.1009	Prigen	KELURAHAN	67157
3383	298	35.14.10.2001	Jatiarjo	DESA	67157
3384	298	35.14.10.2002	Watuagung	DESA	67157
3385	298	35.14.10.2003	Dayurejo	DESA	67157
3386	298	35.14.10.2004	Bulukandang	DESA	67157
3387	298	35.14.10.2005	Ketanireng	DESA	67157
4915	394	35.19.05.2004	Bolo	DESA	63182
3388	298	35.14.10.2006	Sukolelo	DESA	67157
3389	298	35.14.10.2010	Lumbangrejo	DESA	67157
3390	298	35.14.10.2011	Sukoreno	DESA	67157
3391	298	35.14.10.2012	Sekarjoho	DESA	67157
3392	298	35.14.10.2013	Gambiran	DESA	67157
3393	298	35.14.10.2014	Candiwates	DESA	67157
3394	299	35.14.11.1006	Kutorejo	KELURAHAN	67156
3395	299	35.14.11.1007	Jogosari	KELURAHAN	67156
3396	299	35.14.11.1008	Petungasri	KELURAHAN	67156
3397	299	35.14.11.1011	Pandaan	KELURAHAN	67156
3398	299	35.14.11.2001	Plintahan	DESA	67156
3399	299	35.14.11.2002	Durensewu	DESA	67156
3400	299	35.14.11.2003	Karangjati	DESA	67156
3401	299	35.14.11.2004	Wedoro	DESA	67156
3402	299	35.14.11.2005	Tunggulwulung	DESA	67156
3403	299	35.14.11.2009	Sumbergedang	DESA	67156
3404	299	35.14.11.2010	Tawangrejo	DESA	67156
3405	299	35.14.11.2012	Nogosari	DESA	67156
3406	299	35.14.11.2013	Kebonwaris	DESA	67156
3407	299	35.14.11.2014	Sebani	DESA	67156
3408	299	35.14.11.2015	Banjarsari	DESA	67156
3409	299	35.14.11.2016	Banjarkejen	DESA	67156
3410	299	35.14.11.2017	Kemirisewu	DESA	67156
3411	299	35.14.11.2018	Sumberrejo	DESA	67156
3412	300	35.14.12.2001	Wonosunyo	DESA	67155
3413	300	35.14.12.2002	Sumbersuko	DESA	67155
3414	300	35.14.12.2003	Wonosari	DESA	67155
3415	300	35.14.12.2004	Kepulungan	DESA	67155
3416	300	35.14.12.2005	Randupitu	DESA	67155
3417	300	35.14.12.2006	Ngerong	DESA	67155
3418	300	35.14.12.2007	Karangrejo	DESA	67155
3419	300	35.14.12.2008	Bulusari	DESA	67155
3420	300	35.14.12.2009	Jeruk Purut	DESA	67155
3421	300	35.14.12.2010	Watukosek	DESA	67155
3422	300	35.14.12.2011	Carat	DESA	67155
3423	300	35.14.12.2012	Kejapanan	DESA	67155
3424	300	35.14.12.2013	Winong	DESA	67155
3425	300	35.14.12.2014	Legok	DESA	67155
3426	300	35.14.12.2015	Gempol	DESA	67155
3427	301	35.14.13.1013	Glanggang	KELURAHAN	67154
3428	301	35.14.13.1014	Pagak	KELURAHAN	67154
3429	301	35.14.13.2001	Baujeng	DESA	67154
3430	301	35.14.13.2002	Ngembe	DESA	67154
3431	301	35.14.13.2003	Kenep	DESA	67154
3432	301	35.14.13.2004	Sidowayah	DESA	67154
3433	301	35.14.13.2005	Gajahbendo	DESA	67154
3434	301	35.14.13.2006	Gununggangsir	DESA	67154
3435	301	35.14.13.2007	Wonokoyo	DESA	67154
3436	301	35.14.13.2008	Gunungsari	DESA	67154
3437	301	35.14.13.2009	Cangkringmalang	DESA	67154
3438	301	35.14.13.2010	Kedungringin	DESA	67154
3439	301	35.14.13.2011	Kedungboto	DESA	67154
3440	301	35.14.13.2012	Beji	DESA	67154
3441	302	35.14.14.1001	Kolursari	KELURAHAN	67153
3442	302	35.14.14.1002	Kiduldalem	KELURAHAN	67153
3443	302	35.14.14.1003	Pogar	KELURAHAN	67153
3444	302	35.14.14.1004	Kauman	KELURAHAN	67153
3445	302	35.14.14.1005	Bendomungal	KELURAHAN	67153
3446	302	35.14.14.1006	Kersikan	KELURAHAN	67153
3447	302	35.14.14.1007	Gempeng	KELURAHAN	67153
3448	302	35.14.14.1008	Dermo	KELURAHAN	67153
3449	302	35.14.14.1009	Latek	KELURAHAN	67153
3450	302	35.14.14.1012	Kalianyar	KELURAHAN	67153
3451	302	35.14.14.1014	Kalirejo	KELURAHAN	67153
3452	302	35.14.14.2010	Masangan	DESA	67153
3453	302	35.14.14.2011	Raci	DESA	67153
3454	302	35.14.14.2013	Manaruwi	DESA	67153
3455	302	35.14.14.2015	Tambakan	DESA	67153
3456	303	35.14.15.2001	Kalisat	DESA	67152
3457	303	35.14.15.2002	Tampung	DESA	67152
3458	303	35.14.15.2003	Pajaran	DESA	67152
3459	303	35.14.15.2004	Siyar	DESA	67152
3460	303	35.14.15.2005	Genengwaru	DESA	67152
3461	303	35.14.15.2006	Kanigoro	DESA	67152
3462	303	35.14.15.2007	Sumberglagah	DESA	67152
3463	303	35.14.15.2008	Krengih	DESA	67152
3464	303	35.14.15.2009	Rembang	DESA	67152
3465	303	35.14.15.2010	Orobulu	DESA	67152
3466	303	35.14.15.2011	Kedungbanteng	DESA	67152
3467	303	35.14.15.2012	Oro-Oro Ombowetan	DESA	67152
3468	303	35.14.15.2013	Oro-Oro Ombokulon	DESA	67152
3469	303	35.14.15.2014	Pekoren	DESA	67152
3470	303	35.14.15.2015	Pejangkungan	DESA	67152
3471	303	35.14.15.2016	Pandean	DESA	67152
3472	303	35.14.15.2017	Mojoparon	DESA	67152
3473	304	35.14.16.2001	Pukul	DESA	67151
3474	304	35.14.16.2002	Gambirkuning	DESA	67151
3475	304	35.14.16.2003	Mulyorejo	DESA	67151
3476	304	35.14.16.2004	Kebotohan	DESA	67151
3477	304	35.14.16.2005	Ngabar	DESA	67151
3478	304	35.14.16.2006	Slambrit	DESA	67151
3479	304	35.14.16.2007	Jeruk	DESA	67151
3480	304	35.14.16.2008	Klampisrejo	DESA	67151
3481	304	35.14.16.2009	Plinggisan	DESA	67151
3482	304	35.14.16.2010	Tambaksari	DESA	67151
3483	304	35.14.16.2011	Dhompo	DESA	67151
3484	304	35.14.16.2012	Ngempit	DESA	67151
3485	304	35.14.16.2013	Sidogiri	DESA	67151
3486	304	35.14.16.2014	Karanganyar	DESA	67151
3487	304	35.14.16.2015	Selotambak	DESA	67151
3488	304	35.14.16.2016	Curahdukuh	DESA	67151
3489	304	35.14.16.2017	Rejosari	DESA	67151
3490	304	35.14.16.2018	Asemkandang	DESA	67151
3491	304	35.14.16.2019	Tambakrejo	DESA	67151
3492	304	35.14.16.2020	Kalirejo	DESA	67151
3493	304	35.14.16.2021	Semare	DESA	67151
3494	304	35.14.16.2022	Kraton	DESA	67151
3495	304	35.14.16.2023	Pulokerto	DESA	67151
3496	304	35.14.16.2024	Bendungan	DESA	67151
3497	304	35.14.16.2025	Gerongan	DESA	67151
3498	305	35.14.17.2001	Susukanrejo	DESA	67171
3499	305	35.14.17.2002	Warungdowo	DESA	67171
3500	305	35.14.17.2003	Pleret	DESA	67171
3501	305	35.14.17.2004	Parasrejo	DESA	67171
3502	305	35.14.17.2005	Logowok	DESA	67171
3503	305	35.14.17.2006	Tidu	DESA	67171
3504	305	35.14.17.2007	Sungiwetan	DESA	67171
3505	305	35.14.17.2008	Sungikulon	DESA	67171
3506	305	35.14.17.2009	Sukorejo	DESA	67171
3507	306	35.14.18.1016	Gondang Wetan	KELURAHAN	67174
3508	306	35.14.18.2001	Tebas	DESA	67174
3509	306	35.14.18.2002	Brambang	DESA	67174
3510	306	35.14.18.2003	Bayeman	DESA	67174
3511	306	35.14.18.2004	Keboncandi	DESA	67174
3512	306	35.14.18.2005	Tenggilisrejo	DESA	67174
3513	306	35.14.18.2006	Wonojati	DESA	67174
3514	306	35.14.18.2007	Wonosari	DESA	67174
3515	306	35.14.18.2008	Kersikan	DESA	67174
3516	306	35.14.18.2009	Karangsentul	DESA	67174
3517	306	35.14.18.2010	Gayam	DESA	67174
3518	306	35.14.18.2011	Lajuk	DESA	67174
3519	306	35.14.18.2012	Kalirejo	DESA	67174
3520	306	35.14.18.2013	Pateguhan	DESA	67174
3521	306	35.14.18.2014	Grogol	DESA	67174
3522	306	35.14.18.2015	Pekangkungan	DESA	67174
3523	306	35.14.18.2017	Ranggeh	DESA	67174
3524	306	35.14.18.2018	Sekarputih	DESA	67174
3525	306	35.14.18.2019	Bajangan	DESA	67174
3526	306	35.14.18.2020	Gondangrejo	DESA	67174
3527	307	35.14.19.2001	Minggir	DESA	67182
3528	307	35.14.19.2002	Karangtengah	DESA	67182
3529	307	35.14.19.2003	Kedungrejo	DESA	67182
3530	307	35.14.19.2004	Umbulan	DESA	67182
3531	307	35.14.19.2005	Sidepan	DESA	67182
3532	307	35.14.19.2006	Sruwi	DESA	67182
3533	307	35.14.19.2007	Jeladri	DESA	67182
3534	307	35.14.19.2008	Sumberrejo	DESA	67182
3535	307	35.14.19.2009	Prodo	DESA	67182
3536	307	35.14.19.2010	Lebak	DESA	67182
3537	307	35.14.19.2011	Menyarik	DESA	67182
3538	307	35.14.19.2012	Kandung	DESA	67182
3539	307	35.14.19.2013	Mendalan	DESA	67182
3540	307	35.14.19.2014	Penataan	DESA	67182
3541	307	35.14.19.2015	Winongan Kidul	DESA	67182
3542	307	35.14.19.2016	Bandaran	DESA	67182
3543	307	35.14.19.2017	Winongan Lor	DESA	67182
3544	307	35.14.19.2018	Gading	DESA	67182
3545	308	35.14.20.1005	Gratitunon	KELURAHAN	67184
3546	308	35.14.20.2001	Kebonrejo	DESA	67184
3547	308	35.14.20.2002	Karanglo	DESA	67184
3548	308	35.14.20.2003	Rebalas	DESA	67184
3549	308	35.14.20.2004	Plososari	DESA	67184
3550	308	35.14.20.2006	Kalipang	DESA	67184
3551	308	35.14.20.2007	Trewung	DESA	67184
3552	308	35.14.20.2008	Kambinganrejo	DESA	67184
3553	308	35.14.20.2009	Karangkliwon	DESA	67184
3554	308	35.14.20.2010	Kedawungkulon	DESA	67184
3555	308	35.14.20.2011	Kedawungwetan	DESA	67184
3556	308	35.14.20.2012	Sumberagung	DESA	67184
3557	308	35.14.20.2013	Ranuklindungan	DESA	67184
3558	308	35.14.20.2014	Sumberdawesari	DESA	67184
3559	308	35.14.20.2015	Cukurgondang	DESA	67184
3560	309	35.14.21.2001	Sanganom	DESA	67185
3561	309	35.14.21.2002	Sebalong	DESA	67185
3562	309	35.14.21.2003	Wotgalih	DESA	67185
3563	309	35.14.21.2004	Watestani	DESA	67185
3564	309	35.14.21.2005	Nguling	DESA	67185
3565	309	35.14.21.2006	Sedarum	DESA	67185
3566	309	35.14.21.2007	Dandanggendis	DESA	67185
3567	309	35.14.21.2008	Sumberanyar	DESA	67185
3568	309	35.14.21.2009	Sudimulyo	DESA	67185
3569	309	35.14.21.2010	Penunggul	DESA	67185
3570	309	35.14.21.2011	Mlaten	DESA	67185
3571	309	35.14.21.2012	Kedawang	DESA	67185
3572	309	35.14.21.2013	Randuati	DESA	67185
3573	309	35.14.21.2014	Kapasan	DESA	67185
3574	309	35.14.21.2015	Watuprapat	DESA	67185
3575	310	35.14.22.2001	Rowogempol	DESA	67186
3576	310	35.14.22.2002	Gejugjati	DESA	67186
3577	310	35.14.22.2003	Alastlogo	DESA	67186
3578	310	35.14.22.2004	Balonganyar	DESA	67186
3579	310	35.14.22.2005	Branang	DESA	67186
3580	310	35.14.22.2006	Tampung	DESA	67186
3581	310	35.14.22.2007	Tambaklekok	DESA	67186
3582	310	35.14.22.2008	Jatirejo	DESA	67186
3583	310	35.14.22.2009	Pasinan	DESA	67186
3584	310	35.14.22.2010	Wates	DESA	67186
3585	310	35.14.22.2011	Semedusari	DESA	67186
3586	311	35.14.23.2001	Sadengrejo	DESA	67181
3587	311	35.14.23.2002	Pandanrejo	DESA	67181
3588	311	35.14.23.2003	Ketegan	DESA	67181
3589	311	35.14.23.2004	Toyaning	DESA	67181
3590	311	35.14.23.2005	Arjosari	DESA	67181
3591	311	35.14.23.2006	Kawisrejo	DESA	67181
3592	311	35.14.23.2007	Rejoso Kidul	DESA	67181
3593	311	35.14.23.2008	Manikrejo	DESA	67181
3594	311	35.14.23.2009	Karangpandan	DESA	67181
3595	311	35.14.23.2010	Sambirejo	DESA	67181
3596	311	35.14.23.2011	Kedungbako	DESA	67181
3597	311	35.14.23.2012	Rejosolor	DESA	67181
3598	311	35.14.23.2013	Patuguran	DESA	67181
3599	311	35.14.23.2014	Kemantrenrejo	DESA	67181
3600	311	35.14.23.2015	Segoropuro	DESA	67181
3601	311	35.14.23.2016	Jarangan	DESA	67181
3602	312	35.14.24.2001	Mororejo	DESA	67177
3603	312	35.14.24.2002	Podokoyo	DESA	67177
3604	312	35.14.24.2003	Ngadiwono	DESA	67177
3605	312	35.14.24.2004	Tosari	DESA	67177
3606	312	35.14.24.2005	Wonokitri	DESA	67177
3607	312	35.14.24.2006	Baledono	DESA	67177
3608	312	35.14.24.2007	Sedaeng	DESA	67177
3609	312	35.14.24.2008	Kandangan	DESA	67177
3610	313	35.15.01.2001	Mliriprowo	DESA	61265
3611	313	35.15.01.2002	Kedungbocok	DESA	61265
3612	313	35.15.01.2003	Singogalih	DESA	61265
3613	313	35.15.01.2004	Tarik	DESA	61265
3614	313	35.15.01.2005	Mergobener	DESA	61265
3615	313	35.15.01.2006	Mergosari	DESA	61265
3616	313	35.15.01.2007	Kendalsewu	DESA	61265
3617	313	35.15.01.2008	Klantingsari	DESA	61265
3618	313	35.15.01.2009	Kalimati	DESA	61265
3619	313	35.15.01.2010	Gempolklutuk	DESA	61265
3620	313	35.15.01.2011	Banjarwungu	DESA	61265
3621	313	35.15.01.2012	Balongmacekan	DESA	61265
3622	313	35.15.01.2013	Gampingrowo	DESA	61265
3623	313	35.15.01.2014	Sebani	DESA	61265
3624	313	35.15.01.2015	Kramattemenggung	DESA	61265
3625	313	35.15.01.2016	Mindugading	DESA	61265
3626	313	35.15.01.2017	Kemuning	DESA	61265
3627	313	35.15.01.2018	Janti	DESA	61265
3628	313	35.15.01.2019	Segodobancang	DESA	61265
3629	313	35.15.01.2020	Kedinding	DESA	61265
3630	314	35.15.02.2001	Prambon	DESA	61264
3631	314	35.15.02.2002	Kajartengguli	DESA	61264
3632	314	35.15.02.2003	Gedangrowo	DESA	61264
3633	314	35.15.02.2004	Wirobiting	DESA	61264
3634	314	35.15.02.2005	Simpang	DESA	61264
3635	314	35.15.02.2006	Bulang	DESA	61264
3636	314	35.15.02.2007	Gampang	DESA	61264
3637	314	35.15.02.2008	Jatikalang	DESA	61264
3638	314	35.15.02.2009	Jatialun-alun	DESA	61264
3639	314	35.15.02.2010	Pejangkungan	DESA	61264
3640	314	35.15.02.2011	Kedungsugo	DESA	61264
3641	314	35.15.02.2012	Kedungwonokerto	DESA	61264
3642	314	35.15.02.2013	Bendotretek	DESA	61264
3643	314	35.15.02.2014	Wonoplintahan	DESA	61264
3644	314	35.15.02.2015	Kedungkembar	DESA	61264
3645	314	35.15.02.2016	Jedongcangkring	DESA	61264
3646	314	35.15.02.2017	Cangkringturi	DESA	61264
3647	314	35.15.02.2018	Simogirang	DESA	61264
3648	314	35.15.02.2019	Temu	DESA	61264
3649	314	35.15.02.2020	Watutulis	DESA	61264
3650	315	35.15.03.2001	Tambakrejo	DESA	61275
3651	315	35.15.03.2002	Keper	DESA	61275
3652	315	35.15.03.2003	Kedungsumur	DESA	61275
3653	315	35.15.03.2004	Kedungrawan	DESA	61275
3654	315	35.15.03.2005	Tanjekwagir	DESA	61275
3655	315	35.15.03.2006	Mojoruntut	DESA	61275
3656	315	35.15.03.2007	Gading	DESA	61275
3657	315	35.15.03.2008	Wangkal	DESA	61275
3658	315	35.15.03.2009	Jenggot	DESA	61275
3659	315	35.15.03.2010	Waung	DESA	61275
3660	315	35.15.03.2011	Ploso	DESA	61275
3661	315	35.15.03.2012	Rejeni	DESA	61275
3662	315	35.15.03.2013	Kandangan	DESA	61275
3663	315	35.15.03.2014	Krembung	DESA	61275
3664	315	35.15.03.2015	Lemujut	DESA	61275
3665	315	35.15.03.2016	Cangkring	DESA	61275
3666	315	35.15.03.2017	Keret	DESA	61275
3667	315	35.15.03.2018	Wonomlati	DESA	61275
3668	315	35.15.03.2019	Balonggarut	DESA	61275
3669	316	35.15.04.1003	Porong	KELURAHAN	61274
3670	316	35.15.04.1004	Juwetkenongo	KELURAHAN	61274
3671	316	35.15.04.1006	Gedang	KELURAHAN	61274
3672	316	35.15.04.2001	Kebonagung	DESA	61274
3673	316	35.15.04.2002	Kedungsolo	DESA	61274
3674	316	35.15.04.2007	Kesambi	DESA	61274
3675	316	35.15.04.2008	Kebakalan	DESA	61274
3676	316	35.15.04.2009	Lajuk	DESA	61274
3677	316	35.15.04.2010	Kedungboto	DESA	61274
3678	316	35.15.04.2011	Candipari	DESA	61274
3679	316	35.15.04.2012	Pamotan	DESA	61274
3680	316	35.15.04.2015	Glagaharum	DESA	61274
3681	316	35.15.04.2016	Plumbon	DESA	61274
3682	316	35.15.04.2018	Wunut	DESA	61274
3683	316	35.15.04.2019	Pesawahan	DESA	61274
3684	317	35.15.05.2001	Panggreh	DESA	61276
3685	317	35.15.05.2002	Trompoasri	DESA	61276
3686	317	35.15.05.2003	Kedungrejo	DESA	61276
3687	317	35.15.05.2004	Semambung	DESA	61276
3688	317	35.15.05.2005	Kedungpandan	DESA	61276
3689	317	35.15.05.2006	Kupang	DESA	61276
3690	317	35.15.05.2007	Tambakkalisogo	DESA	61276
3691	317	35.15.05.2008	Balongtani	DESA	61276
3692	317	35.15.05.2009	Jemirahan	DESA	61276
3693	317	35.15.05.2010	Dukuhsari	DESA	61276
3694	317	35.15.05.2011	Kedungcangkring	DESA	61276
3695	317	35.15.05.2014	Keboguyang	DESA	61276
3696	317	35.15.05.2015	Permisan	DESA	61276
3697	318	35.15.06.2001	Kalisampurno	DESA	61272
3698	318	35.15.06.2002	Ketapang	DESA	61272
3699	318	35.15.06.2004	Kalitengah	DESA	61272
3700	318	35.15.06.2005	Gempolsari	DESA	61272
3701	318	35.15.06.2006	Sentul	DESA	61272
3702	318	35.15.06.2007	Penatarsewu	DESA	61272
3703	318	35.15.06.2008	Banjarasri	DESA	61272
3704	318	35.15.06.2009	Banjarpanji	DESA	61272
3705	318	35.15.06.2010	Kedungbanteng	DESA	61272
3706	318	35.15.06.2011	Kalidawir	DESA	61272
3707	318	35.15.06.2012	Putat	DESA	61272
3708	318	35.15.06.2013	Ngaban	DESA	61272
3709	318	35.15.06.2014	Kludan	DESA	61272
3710	318	35.15.06.2015	Boro	DESA	61272
3711	318	35.15.06.2016	Kedensari	DESA	61272
3712	318	35.15.06.2017	Ketegan	DESA	61272
3713	318	35.15.06.2018	Ganggangpanjang	DESA	61272
3714	318	35.15.06.2019	Randegan	DESA	61272
3715	319	35.15.07.2001	Karangtanjung	DESA	61271
3716	319	35.15.07.2002	Sumorame	DESA	61271
3717	319	35.15.07.2003	Ngampelsari	DESA	61271
3718	319	35.15.07.2004	Balonggabus	DESA	61271
3719	319	35.15.07.2005	Balongdowo	DESA	61271
3720	319	35.15.07.2006	Kendalpecabean	DESA	61271
3721	319	35.15.07.2007	Kedungpeluk	DESA	61271
3722	319	35.15.07.2008	Kalipecabean	DESA	61271
3723	319	35.15.07.2009	Klurak	DESA	61271
3724	319	35.15.07.2010	Kebonsari	DESA	61271
3725	319	35.15.07.2011	Gelam	DESA	61271
3726	319	35.15.07.2012	Candi	DESA	61271
3727	319	35.15.07.2013	Sugihwaras	DESA	61271
3728	319	35.15.07.2014	Kedungkendo	DESA	61271
3729	319	35.15.07.2015	Durungbanjar	DESA	61271
3730	319	35.15.07.2016	Durungbedug	DESA	61271
3731	319	35.15.07.2017	Jambangan	DESA	61271
3732	319	35.15.07.2018	Sidodadi	DESA	61271
3733	319	35.15.07.2019	Sepande	DESA	61271
3734	319	35.15.07.2020	Sumokali	DESA	61271
3735	319	35.15.07.2021	Tenggulunan	DESA	61271
3736	319	35.15.07.2022	Bligo	DESA	61271
3737	319	35.15.07.2023	Wedoroklurak	DESA	61271
3738	319	35.15.07.2024	Larangan	DESA	61271
3739	320	35.15.08.1004	Sidokare	KELURAHAN	61214
3740	320	35.15.08.1005	Celep	KELURAHAN	61215
3741	320	35.15.08.1006	Sekardangan	KELURAHAN	61215
3742	320	35.15.08.1007	Gebang	KELURAHAN	61231
3743	320	35.15.08.1009	Bulusidokare	KELURAHAN	61234
3744	320	35.15.08.1010	Pucanganom	KELURAHAN	61217
3745	320	35.15.08.1011	Pekauman	KELURAHAN	61213
3746	320	35.15.08.1012	Lemahputro	KELURAHAN	61213
3747	320	35.15.08.1013	Sidokumpul	KELURAHAN	61212
3748	320	35.15.08.1014	Sidoklumpuk	KELURAHAN	61218
3749	320	35.15.08.1017	Pucang	KELURAHAN	61219
3750	320	35.15.08.1018	Magersari	KELURAHAN	61212
3751	320	35.15.08.1020	Cemengkalang	KELURAHAN	61234
3752	320	35.15.08.1022	Urangagung	KELURAHAN	61234
3753	320	35.15.08.2001	Lebo	DESA	61223
3754	320	35.15.08.2002	Suko	DESA	61224
3755	320	35.15.08.2003	Banjarbendo	DESA	61225
3756	320	35.15.08.2008	Rangkahkidul	DESA	61234
3757	320	35.15.08.2015	Blurukidul	DESA	61233
3758	320	35.15.08.2016	Kemiri	DESA	61234
3759	320	35.15.08.2019	Jati	DESA	61226
3760	320	35.15.08.2021	Cemengbakalan	DESA	61234
3761	320	35.15.08.2023	Sarirogo	DESA	61234
3762	320	35.15.08.2024	Sumput	DESA	61228
3763	321	35.15.09.2001	Janti	DESA	61273
3764	321	35.15.09.2002	Kebaron	DESA	61273
3765	321	35.15.09.2003	Kenongo	DESA	61273
3766	321	35.15.09.2004	Gelang	DESA	61273
3767	321	35.15.09.2005	Jiken	DESA	61273
3768	321	35.15.09.2006	Pangkemiri	DESA	61273
3769	321	35.15.09.2007	Kepatihan	DESA	61273
3770	321	35.15.09.2008	Tulangan	DESA	61273
3771	321	35.15.09.2009	Kepadangan	DESA	61273
3772	321	35.15.09.2010	Tlasih	DESA	61273
3773	321	35.15.09.2011	Kajeksan	DESA	61273
3774	321	35.15.09.2012	Singopadu	DESA	61273
3775	321	35.15.09.2013	Kemantren	DESA	61273
3776	321	35.15.09.2014	Kepunten	DESA	61273
3777	321	35.15.09.2015	Kepuhkemiri	DESA	61273
3778	321	35.15.09.2016	Grinting	DESA	61273
3779	321	35.15.09.2017	Modong	DESA	61273
3780	321	35.15.09.2018	Grogol	DESA	61273
3781	321	35.15.09.2019	Medalem	DESA	61273
3782	321	35.15.09.2020	Sudimoro	DESA	61273
3783	321	35.15.09.2021	Kedondong	DESA	61273
3784	321	35.15.09.2022	Grabagan	DESA	61273
3785	322	35.15.10.2001	Tanggul	DESA	61261
3786	322	35.15.10.2002	Simoketawang	DESA	61261
3787	322	35.15.10.2003	Popoh	DESA	61261
3788	322	35.15.10.2004	Jimbarankulon	DESA	61261
3789	322	35.15.10.2005	Jimbaranwetan	DESA	61261
3790	322	35.15.10.2006	Ketimang	DESA	61261
3791	322	35.15.10.2007	Pilang	DESA	61261
3792	322	35.15.10.2008	Sumberejo	DESA	61261
3793	322	35.15.10.2009	Mojorangagung	DESA	61261
3794	322	35.15.10.2010	Wonokasian	DESA	61261
3795	322	35.15.10.2011	Ploso	DESA	61261
3796	322	35.15.10.2012	Mulyodadi	DESA	61261
3797	322	35.15.10.2013	Wonoayu	DESA	61261
3798	322	35.15.10.2014	Semambung	DESA	61261
3799	322	35.15.10.2015	Simoangin-angin	DESA	61261
3800	322	35.15.10.2016	Wonokalang	DESA	61261
3801	322	35.15.10.2017	Pagerngumbuk	DESA	61261
3802	322	35.15.10.2018	Plaosan	DESA	61261
3803	322	35.15.10.2019	Lambangan	DESA	61261
3804	322	35.15.10.2020	Sawocangkring	DESA	61261
3805	322	35.15.10.2021	Becirongengor	DESA	61261
3806	322	35.15.10.2022	Karangpuri	DESA	61261
3807	322	35.15.10.2023	Candinegoro	DESA	61261
3808	323	35.15.11.1013	Kemasan	KELURAHAN	61262
3809	323	35.15.11.1015	Tambakkemerakan	KELURAHAN	61262
3810	323	35.15.11.1016	Krian	KELURAHAN	61262
3811	323	35.15.11.2001	Tropodo	DESA	61262
3812	323	35.15.11.2002	Sedenganmijen	DESA	61262
3813	323	35.15.11.2003	Katerungan	DESA	61262
3814	323	35.15.11.2004	Jerukgamping	DESA	61262
3815	323	35.15.11.2005	Gamping	DESA	61262
3816	323	35.15.11.2006	Terik	DESA	61262
3817	323	35.15.11.2007	Junwangi	DESA	61262
3818	323	35.15.11.2008	Terungkulon	DESA	61262
3819	323	35.15.11.2009	Terungwetan	DESA	61262
3820	323	35.15.11.2010	Jatikalang	DESA	61262
3821	323	35.15.11.2011	Keboharan	DESA	61262
3822	323	35.15.11.2012	Ponokawan	DESA	61262
3823	323	35.15.11.2014	Sidomojo	DESA	61262
3824	323	35.15.11.2017	Kraton	DESA	61262
3825	323	35.15.11.2018	Sidomulyo	DESA	61262
3826	323	35.15.11.2019	Tempel	DESA	61262
3827	323	35.15.11.2020	Watugolong	DESA	61262
3828	323	35.15.11.2021	Barengkrajan	DESA	61262
3829	323	35.15.11.2022	Sidorejo	DESA	61262
3830	324	35.15.12.2001	Wonokupang	DESA	61263
3831	324	35.15.12.2002	Sumokembangsri	DESA	61263
3832	324	35.15.12.2003	Singkalan	DESA	61263
3833	324	35.15.12.2004	Bakungpringgodani	DESA	61263
3834	324	35.15.12.2005	Wonokarang	DESA	61263
3835	324	35.15.12.2006	Seduri	DESA	61263
3836	324	35.15.12.2007	Bakalanwringinpitu	DESA	61263
3837	324	35.15.12.2008	Gagangkepuhsari	DESA	61263
3838	324	35.15.12.2009	Suwaluh	DESA	61263
3839	324	35.15.12.2010	Watesari	DESA	61263
3840	324	35.15.12.2011	Seketi	DESA	61263
3841	324	35.15.12.2012	Kemangsen	DESA	61263
3842	324	35.15.12.2013	Jabaran	DESA	61263
3843	324	35.15.12.2014	Balongbendo	DESA	61263
3844	324	35.15.12.2015	Jeruklegi	DESA	61263
3845	324	35.15.12.2016	Penambangan	DESA	61263
3846	324	35.15.12.2017	Waruberon	DESA	61263
3847	324	35.15.12.2018	Bogempinggir	DESA	61263
3848	324	35.15.12.2019	Kedungsukodani	DESA	61263
3849	324	35.15.12.2020	Bakungtemenggungan	DESA	61263
3850	325	35.15.13.1005	Taman	KELURAHAN	61257
3851	325	35.15.13.1015	Geluran	KELURAHAN	61257
3852	325	35.15.13.1017	Kalijaten	KELURAHAN	61257
3853	325	35.15.13.1018	Ketegan	KELURAHAN	61257
3854	325	35.15.13.1019	Sepanjang	KELURAHAN	61257
3855	325	35.15.13.1020	Bebekan	KELURAHAN	61257
3856	325	35.15.13.1021	Wonocolo	KELURAHAN	61257
3857	325	35.15.13.1022	Ngelom	KELURAHAN	61257
3858	325	35.15.13.2001	Bohar	DESA	61257
3859	325	35.15.13.2002	Wage	DESA	61257
3860	325	35.15.13.2003	Kedungturi	DESA	61257
3861	325	35.15.13.2004	Jemundo	DESA	61257
3862	325	35.15.13.2006	Sadang	DESA	61257
3863	325	35.15.13.2007	Sambibulu	DESA	61257
3864	325	35.15.13.2008	Bringinbendo	DESA	61257
3865	325	35.15.13.2009	Sidodadi	DESA	61257
3866	325	35.15.13.2010	Kramatjegu	DESA	61257
3867	325	35.15.13.2011	Trosobo	DESA	61257
3868	325	35.15.13.2012	Pertapanmaduretno	DESA	61257
3869	325	35.15.13.2013	Tawangsari	DESA	61257
3870	325	35.15.13.2014	Gilang	DESA	61257
3871	325	35.15.13.2016	Kletek	DESA	61257
3872	325	35.15.13.2023	Tanjungsari	DESA	61257
3873	325	35.15.13.2024	Krembangan	DESA	61212
3874	326	35.15.14.2001	Wilayut	DESA	61258
3875	326	35.15.14.2002	Kebonagung	DESA	61258
3876	326	35.15.14.2003	Anggaswangi	DESA	61258
3877	326	35.15.14.2004	Jumputrejo	DESA	61258
3878	326	35.15.14.2005	Suruh	DESA	61258
3879	326	35.15.14.2006	Pekarungan	DESA	61258
3880	326	35.15.14.2007	Pademonegoro	DESA	61258
3881	326	35.15.14.2008	Cangkringsari	DESA	61258
3882	326	35.15.14.2009	Jogosatru	DESA	61258
3883	326	35.15.14.2010	Ngaresrejo	DESA	61258
3884	326	35.15.14.2011	Sambungrejo	DESA	61258
3885	326	35.15.14.2012	Plumbungan	DESA	61258
3886	326	35.15.14.2013	Sukodono	DESA	61258
3887	326	35.15.14.2014	Kloposepuluh	DESA	61258
3888	326	35.15.14.2015	Masanganwetan	DESA	61258
3889	326	35.15.14.2016	Suko	DESA	61258
3890	326	35.15.14.2017	Masangankulon	DESA	61258
3891	326	35.15.14.2018	Panjunan	DESA	61216
3892	326	35.15.14.2019	Bangsri	DESA	61258
3893	327	35.15.15.2001	Entalsewu	DESA	61252
3894	327	35.15.15.2002	Pagerwojo	DESA	61252
3895	327	35.15.15.2003	Sidokerto	DESA	61252
3896	327	35.15.15.2004	Buduran	DESA	61252
3897	327	35.15.15.2005	Siwalanpanji	DESA	61252
3898	327	35.15.15.2006	Sidomulyo	DESA	61252
3899	327	35.15.15.2007	Prasung	DESA	61252
3900	327	35.15.15.2008	Sawohan	DESA	61252
3901	327	35.15.15.2009	Damarsi	DESA	61252
3902	327	35.15.15.2010	Dukuhtengah	DESA	61252
3903	327	35.15.15.2011	Banjarsari	DESA	61252
3904	327	35.15.15.2012	Wadungasih	DESA	61252
3905	327	35.15.15.2013	Banjarkemantren	DESA	61252
3906	327	35.15.15.2014	Sukorejo	DESA	61252
3907	327	35.15.15.2015	Sidokepung	DESA	61252
3908	328	35.15.16.2001	Ganting	DESA	61254
3909	328	35.15.16.2002	Karangbong	DESA	61254
3910	328	35.15.16.2003	Tebel	DESA	61254
3911	328	35.15.16.2004	Kragan	DESA	61254
3912	328	35.15.16.2005	Gemurung	DESA	61254
3913	328	35.15.16.2006	Punggul	DESA	61254
3914	328	35.15.16.2007	Wedi	DESA	61254
3915	328	35.15.16.2008	Ketajen	DESA	61254
3916	328	35.15.16.2009	Gedangan	DESA	61254
3917	328	35.15.16.2010	Sruni	DESA	61254
3918	328	35.15.16.2011	Keboansikep	DESA	61254
3919	328	35.15.16.2012	Keboananom	DESA	61254
3920	328	35.15.16.2013	Bangah	DESA	61254
3921	328	35.15.16.2014	Sawotratap	DESA	61254
3922	328	35.15.16.2015	Semambung	DESA	61254
3923	329	35.15.17.2001	Kwangsan	DESA	61253
3924	329	35.15.17.2002	Pepe	DESA	61253
3925	329	35.15.17.2003	Buncitan	DESA	61253
3926	329	35.15.17.2004	Kalanganyar	DESA	61253
3927	329	35.15.17.2005	Tambakcemandi	DESA	61253
3928	329	35.15.17.2006	Gisikcemandi	DESA	61253
3929	329	35.15.17.2007	Cemandi	DESA	61253
3930	329	35.15.17.2008	Pulungan	DESA	61253
3931	329	35.15.17.2009	Betro	DESA	61253
3932	329	35.15.17.2010	Sedatiagung	DESA	61253
3933	329	35.15.17.2011	Sedatigede	DESA	61253
3934	329	35.15.17.2012	Pabean	DESA	61253
3935	329	35.15.17.2013	Semampir	DESA	61253
3936	329	35.15.17.2014	Pranti	DESA	61253
3937	329	35.15.17.2015	Segorotambak	DESA	61253
3938	329	35.15.17.2016	Banjarkemuning	DESA	61253
3939	330	35.15.18.2001	Pepelegi	DESA	61256
3940	330	35.15.18.2002	Waru	DESA	61256
3941	330	35.15.18.2003	Kureksari	DESA	61256
3942	330	35.15.18.2004	Ngingas	DESA	61256
3943	330	35.15.18.2005	Tropodo	DESA	61256
3944	330	35.15.18.2006	Tambaksawah	DESA	61256
3945	330	35.15.18.2007	Tambakrejo	DESA	61256
3946	330	35.15.18.2008	Tambakoso	DESA	61256
3947	330	35.15.18.2009	Tambaksumur	DESA	61256
3948	330	35.15.18.2010	Wadungasri	DESA	61256
3949	330	35.15.18.2011	Kepuhkiriman	DESA	61256
3950	330	35.15.18.2012	Berbek	DESA	61256
3951	330	35.15.18.2013	Wedoro	DESA	61256
3952	330	35.15.18.2014	Janti	DESA	61256
3953	330	35.15.18.2015	Kedungrejo	DESA	61256
3954	330	35.15.18.2016	Medaeng	DESA	61256
3955	330	35.15.18.2017	Bungurasih	DESA	61256
3956	331	35.16.01.2001	Tawangrejo	DESA	61373
3957	331	35.16.01.2002	Rejosari	DESA	61373
3958	331	35.16.01.2003	Jembul	DESA	61373
3959	331	35.16.01.2004	Manting	DESA	61373
3960	331	35.16.01.2005	Sumberjati	DESA	61373
3961	331	35.16.01.2006	Lebakjabung	DESA	61373
3962	331	35.16.01.2007	Bleberan	DESA	61373
3963	331	35.16.01.2008	Sumberagung	DESA	61373
3964	331	35.16.01.2009	Baureno	DESA	61373
3965	331	35.16.01.2010	Jatirejo	DESA	61373
3966	331	35.16.01.2011	Dukuhngarjo	DESA	61373
3967	331	35.16.01.2012	Gading	DESA	61373
3968	331	35.16.01.2013	Kumitir	DESA	61373
3969	331	35.16.01.2014	Sumengko	DESA	61373
3970	331	35.16.01.2015	Gebangsari	DESA	61373
3971	331	35.16.01.2016	Dinoyo	DESA	61373
3972	331	35.16.01.2017	Padangasri	DESA	61373
3973	331	35.16.01.2018	Mojogeneng	DESA	61373
3974	331	35.16.01.2019	Karangjeruk	DESA	61373
3975	332	35.16.02.2001	Gumeng	DESA	61372
3976	332	35.16.02.2002	Begaganlimo	DESA	61372
3977	332	35.16.02.2003	Kalikatir	DESA	61372
3978	332	35.16.02.2004	Dilem	DESA	61372
3979	332	35.16.02.2005	Ngembat	DESA	61372
3980	332	35.16.02.2006	Jatidukuh	DESA	61372
3981	332	35.16.02.2007	Bening	DESA	61372
3982	332	35.16.02.2008	Karangkuten	DESA	61372
3983	332	35.16.02.2009	Tawar	DESA	61372
3984	332	35.16.02.2010	Pohjejer	DESA	61372
3985	332	35.16.02.2011	Wonoploso	DESA	61372
3986	332	35.16.02.2012	Pugeran	DESA	61372
3987	332	35.16.02.2013	Gondang	DESA	61372
3988	332	35.16.02.2014	Kebontunggul	DESA	61372
3989	332	35.16.02.2015	Kemasantani	DESA	61372
3990	332	35.16.02.2016	Padi	DESA	61372
3991	332	35.16.02.2017	Bakalan	DESA	61372
3992	332	35.16.02.2018	Centong	DESA	61372
3993	333	35.16.03.2001	Kemiri	DESA	61374
3994	333	35.16.03.2002	Wiyu	DESA	61374
3995	333	35.16.03.2003	Kesimantengah	DESA	61374
3996	333	35.16.03.2004	Sajen	DESA	61374
3997	333	35.16.03.2005	Pacet	DESA	61374
3998	333	35.16.03.2006	Padusan	DESA	61374
3999	333	35.16.03.2007	Cepokolimo	DESA	61374
4000	333	35.16.03.2008	Claket	DESA	61374
4001	333	35.16.03.2009	Cembor	DESA	61374
4002	333	35.16.03.2010	Nogosari	DESA	61374
4003	333	35.16.03.2011	Kembangbelor	DESA	61374
4004	333	35.16.03.2012	Mojokembang	DESA	61374
4005	333	35.16.03.2013	Bendunganjati	DESA	61374
4006	333	35.16.03.2014	Petak	DESA	61374
4007	333	35.16.03.2015	Candiwatu	DESA	61374
4008	333	35.16.03.2016	Warugunung	DESA	61374
4009	333	35.16.03.2017	Tanjungkenongo	DESA	61374
4010	333	35.16.03.2018	Sumberkembar	DESA	61374
4011	333	35.16.03.2019	Kuripansari	DESA	61374
4012	333	35.16.03.2020	Pandanarum	DESA	61374
4013	334	35.16.04.2001	Ketapanrame	DESA	61375
4014	334	35.16.04.2002	Trawas	DESA	61375
4015	334	35.16.04.2003	Selotapak	DESA	61375
4016	334	35.16.04.2004	Tamiajeng	DESA	61375
4017	334	35.16.04.2005	Kesiman	DESA	61375
4018	334	35.16.04.2006	Belik	DESA	61375
4019	334	35.16.04.2007	Duyung	DESA	61375
4020	334	35.16.04.2008	Penanggungan	DESA	61375
4021	334	35.16.04.2009	Kedungudi	DESA	61375
4022	334	35.16.04.2010	Sukosari	DESA	61375
4023	334	35.16.04.2011	Jatijejer	DESA	61375
4024	334	35.16.04.2012	Sugeng	DESA	61375
4025	334	35.16.04.2013	Seloliman	DESA	61375
4026	335	35.16.05.2001	Srigading	DESA	61385
4027	335	35.16.05.2002	Kesemen	DESA	61385
4028	335	35.16.05.2003	Kutogirang	DESA	61385
4029	335	35.16.05.2004	Lolawang	DESA	61385
4030	335	35.16.05.2005	Wotanmasjedong	DESA	61385
4031	335	35.16.05.2006	Tanjangrono	DESA	61385
4032	335	35.16.05.2007	Kunjorowesi	DESA	61385
4033	335	35.16.05.2008	Manduro Manggunggajah	DESA	61385
4034	335	35.16.05.2009	Wonosari	DESA	61385
4035	335	35.16.05.2010	Ngoro	DESA	61385
4036	335	35.16.05.2011	Sedati	DESA	61385
4037	335	35.16.05.2012	Purwojati	DESA	61385
4038	335	35.16.05.2013	Jasem	DESA	61385
4039	335	35.16.05.2014	Sukoanyar	DESA	61385
4040	335	35.16.05.2015	Bandarasri	DESA	61385
4041	335	35.16.05.2016	Kembangsri	DESA	61385
4042	335	35.16.05.2017	Candiharjo	DESA	61385
4043	335	35.16.05.2018	Watesnegoro	DESA	61385
4044	335	35.16.05.2019	Tambakrejo	DESA	61385
4045	336	35.16.06.2001	Purworejo	DESA	61384
4046	336	35.16.06.2002	Mojorejo	DESA	61384
4047	336	35.16.06.2003	Curahmojo	DESA	61384
4048	336	35.16.06.2004	Sekargadung	DESA	61384
4049	336	35.16.06.2005	Tempuran	DESA	61384
4050	336	35.16.06.2006	Jatilangkung	DESA	61384
4051	336	35.16.06.2007	Banjartanggul	DESA	61384
4052	336	35.16.06.2008	Kalipuro	DESA	61384
4053	336	35.16.06.2009	Randuharjo	DESA	61384
4054	336	35.16.06.2010	Kembangringgit	DESA	61384
4055	336	35.16.06.2011	Pungging	DESA	61384
4056	336	35.16.06.2012	Lebaksono	DESA	61384
4057	336	35.16.06.2013	Tunggalpager	DESA	61384
4058	336	35.16.06.2014	Balongmasin	DESA	61384
4059	336	35.16.06.2015	Jabontegal	DESA	61384
4060	336	35.16.06.2016	Kedungmungal	DESA	61384
4061	336	35.16.06.2017	Watukenongo	DESA	61384
4062	336	35.16.06.2018	Ngrame	DESA	61384
4063	336	35.16.06.2019	Bangun	DESA	61384
4064	337	35.16.07.2001	Payungrejo	DESA	61383
4065	337	35.16.07.2002	Simbaringin	DESA	61383
4066	337	35.16.07.2003	Sampangagung	DESA	61383
4067	337	35.16.07.2004	Jiyu	DESA	61383
4068	337	35.16.07.2005	Pesanggrahan	DESA	61383
4069	337	35.16.07.2006	Windurejo	DESA	61383
4070	337	35.16.07.2007	Kertosari	DESA	61383
4071	337	35.16.07.2008	Kepuharum	DESA	61383
4072	337	35.16.07.2009	Gedangan	DESA	61383
4073	337	35.16.07.2010	Kutorejo	DESA	61383
4074	337	35.16.07.2011	Karangdiyeng	DESA	61383
4075	337	35.16.07.2012	Sawo	DESA	61383
4076	337	35.16.07.2013	Wonodadi	DESA	61383
4077	337	35.16.07.2014	Singowangi	DESA	61383
4078	337	35.16.07.2015	Kepuhpandak	DESA	61383
4079	337	35.16.07.2016	Karangasem	DESA	61383
4080	337	35.16.07.2017	Kaligoro	DESA	61383
4081	338	35.16.08.1004	Kauman	KELURAHAN	61382
4082	338	35.16.08.1005	Sarirejo	KELURAHAN	61382
4083	338	35.16.08.1006	Sawahan	KELURAHAN	61382
4084	338	35.16.08.1007	Mojosari	KELURAHAN	61382
4085	338	35.16.08.1008	Wonokusumo	KELURAHAN	61382
4086	338	35.16.08.2001	Sumbertanggul	DESA	61382
4087	338	35.16.08.2002	Belahantengah	DESA	61382
4088	338	35.16.08.2003	Awang-awang	DESA	61382
4089	338	35.16.08.2009	Seduri	DESA	61382
4090	338	35.16.08.2010	Mojosulur	DESA	61382
4091	338	35.16.08.2011	Randubango	DESA	61382
4092	338	35.16.08.2012	Jotangan	DESA	61382
4093	338	35.16.08.2013	Menanggal	DESA	61382
4094	338	35.16.08.2014	Pekukuhan	DESA	61382
4095	338	35.16.08.2015	Modopuro	DESA	61382
4096	338	35.16.08.2016	Kebondalem	DESA	61382
4097	338	35.16.08.2017	Kedunggempol	DESA	61382
4098	338	35.16.08.2018	Ngimbangan	DESA	61382
4099	338	35.16.08.2019	Leminggir	DESA	61382
4100	339	35.16.09.2001	Punggul	DESA	61371
4101	339	35.16.09.2002	Kalen	DESA	61371
4102	339	35.16.09.2003	Kedunggede	DESA	61371
4103	339	35.16.09.2004	Mojokarang	DESA	61371
4104	339	35.16.09.2005	Segunung	DESA	61371
4105	339	35.16.09.2006	Talok	DESA	61371
4106	339	35.16.09.2007	Sumbersono	DESA	61371
4107	339	35.16.09.2008	Sambilawang	DESA	61371
4108	339	35.16.09.2009	Jrambe	DESA	61371
4109	339	35.16.09.2010	Randugenengan	DESA	61371
4110	339	35.16.09.2011	Pohkecik	DESA	61371
4111	339	35.16.09.2012	Dlanggu	DESA	61371
4112	339	35.16.09.2013	Ngembeh	DESA	61371
4113	339	35.16.09.2014	Sumberkarang	DESA	61371
4114	339	35.16.09.2015	Kedunglengkong	DESA	61371
4115	339	35.16.09.2016	Tumapel	DESA	61371
4116	340	35.16.10.2001	Pacing	DESA	61381
4117	340	35.16.10.2002	Sumberwono	DESA	61381
4118	340	35.16.10.2003	Kedunguneng	DESA	61381
4119	340	35.16.10.2004	Kutoporong	DESA	61381
4120	340	35.16.10.2005	Ngastemi	DESA	61381
4121	340	35.16.10.2006	Peterongan	DESA	61381
4122	340	35.16.10.2007	Bangsal	DESA	61381
4123	340	35.16.10.2008	Sumbertebu	DESA	61381
4124	340	35.16.10.2009	Sidomulyo	DESA	61381
4125	340	35.16.10.2010	Gayam	DESA	61381
4126	340	35.16.10.2011	Tinggarbuntut	DESA	61381
4127	340	35.16.10.2012	Pekuwon	DESA	61381
4128	340	35.16.10.2013	Salen	DESA	61381
4129	340	35.16.10.2014	Mejoyo	DESA	61381
4130	340	35.16.10.2015	Ngrowo	DESA	61381
4131	340	35.16.10.2016	Puloniti	DESA	61381
4132	340	35.16.10.2017	Mojotamping	DESA	61381
4133	341	35.16.11.2001	Tampungrejo	DESA	61363
4134	341	35.16.11.2002	Plososari	DESA	61363
4135	341	35.16.11.2003	Kintelan	DESA	61363
4136	341	35.16.11.2004	Brayung	DESA	61363
4137	341	35.16.11.2005	Ketemasdungus	DESA	61363
4138	341	35.16.11.2006	Puri	DESA	61363
4139	341	35.16.11.2007	Tangunan	DESA	61363
4140	341	35.16.11.2008	Kebonagung	DESA	61363
4141	341	35.16.11.2009	Sumbergirang	DESA	61363
4142	341	35.16.11.2010	Mlaten	DESA	61363
4143	341	35.16.11.2011	Medali	DESA	61363
4144	341	35.16.11.2012	Balongmojo	DESA	61363
4145	341	35.16.11.2013	Sumolawang	DESA	61363
4146	341	35.16.11.2014	Tambakagung	DESA	61363
4147	341	35.16.11.2016	Banjaragung	DESA	61363
4148	341	35.16.11.2017	Kenanten	DESA	61363
4149	342	35.16.12.2001	Jambuwok	DESA	61362
4150	342	35.16.12.2002	Domas	DESA	61362
4151	342	35.16.12.2003	Beloh	DESA	61362
4152	342	35.16.12.2004	Temon	DESA	61362
4153	342	35.16.12.2005	Pakis	DESA	61362
4154	342	35.16.12.2006	Sentonorejo	DESA	61362
4155	342	35.16.12.2007	Trowulan	DESA	61362
4156	342	35.16.12.2008	Bejijong	DESA	61362
4157	342	35.16.12.2009	Kejagan	DESA	61362
4158	342	35.16.12.2010	Jatipasar	DESA	61362
4159	342	35.16.12.2011	Watesumpak	DESA	61362
4160	342	35.16.12.2012	Wonorejo	DESA	61362
4161	342	35.16.12.2013	Panggih	DESA	61362
4162	342	35.16.12.2014	Tawangsari	DESA	61362
4163	342	35.16.12.2015	Bicak	DESA	61362
4164	342	35.16.12.2016	Balongwono	DESA	61362
4165	343	35.16.13.2001	Gemekan	DESA	61361
4166	343	35.16.13.2002	Blimbingsari	DESA	61361
4167	343	35.16.13.2003	Brangkal	DESA	61361
4168	343	35.16.13.2004	Kedungmaling	DESA	61361
4169	343	35.16.13.2005	Klinterejo	DESA	61361
4170	343	35.16.13.2006	Modongan	DESA	61361
4171	343	35.16.13.2007	Sambiroto	DESA	61361
4172	343	35.16.13.2008	Jampirogo	DESA	61361
4173	343	35.16.13.2009	Japan	DESA	61361
4174	343	35.16.13.2010	Sooko	DESA	61361
4175	343	35.16.13.2011	Wringinrejo	DESA	61361
4176	343	35.16.13.2012	Karangkedawang	DESA	61361
4177	343	35.16.13.2013	Mojoranu	DESA	61361
4178	343	35.16.13.2014	Tempuran	DESA	61361
4179	343	35.16.13.2015	Ngingasrembyong	DESA	61361
4180	344	35.16.14.2001	Ngareskidul	DESA	61351
4181	344	35.16.14.2002	Gembongan	DESA	61351
4182	344	35.16.14.2003	Gempolkerep	DESA	61351
4183	344	35.16.14.2004	Bandung	DESA	61351
4184	344	35.16.14.2005	Gedeg	DESA	61351
4185	344	35.16.14.2006	Pagerluyung	DESA	61351
4186	344	35.16.14.2007	Kemantren	DESA	61351
4187	344	35.16.14.2008	Terusan	DESA	61351
4188	344	35.16.14.2009	Sidoharjo	DESA	61351
4189	344	35.16.14.2010	Balongsari	DESA	61351
4190	344	35.16.14.2011	Batankrajan	DESA	61351
4191	344	35.16.14.2012	Pagerjo	DESA	61351
4192	344	35.16.14.2013	Jerukseger	DESA	61351
4193	344	35.16.14.2014	Beratwetan	DESA	61351
4194	345	35.16.15.2001	Watesprojo	DESA	61353
4195	345	35.16.15.2002	Betro	DESA	61353
4196	345	35.16.15.2003	Kedungsari	DESA	61353
4197	345	35.16.15.2004	Mojojajar	DESA	61353
4198	345	35.16.15.2005	Beratkulon	DESA	61353
4199	345	35.16.15.2006	Mojosarirejo	DESA	61353
4200	345	35.16.15.2007	Mojowiryo	DESA	61353
4201	345	35.16.15.2008	Mojowatesrejo	DESA	61353
4202	345	35.16.15.2009	Mojogebang	DESA	61353
4203	345	35.16.15.2010	Mojopilang	DESA	61353
4204	345	35.16.15.2011	Mojokusumo	DESA	61353
4205	345	35.16.15.2012	Japanan	DESA	61353
4206	345	35.16.15.2013	Mojokumpul	DESA	61353
4207	345	35.16.15.2014	Tanjungan	DESA	61353
4208	345	35.16.15.2015	Mojorejo	DESA	61353
4209	345	35.16.15.2016	Mojodadi	DESA	61353
4210	345	35.16.15.2017	Kemlagi	DESA	61353
4211	345	35.16.15.2018	Mojowono	DESA	61353
4212	345	35.16.15.2019	Pandankrajan	DESA	61353
4213	345	35.16.15.2020	Mojodowo	DESA	61353
4214	346	35.16.16.2001	Mlirip	DESA	61352
4215	346	35.16.16.2002	Penompo	DESA	61352
4216	346	35.16.16.2003	Canggu	DESA	61352
4217	346	35.16.16.2004	Ngabar	DESA	61352
4218	346	35.16.16.2005	Banjarsari	DESA	61352
4219	346	35.16.16.2006	Sawo	DESA	61352
4220	346	35.16.16.2007	Mojorejo	DESA	61352
4221	346	35.16.16.2008	Jolotundo	DESA	61352
4222	346	35.16.16.2009	Kupang	DESA	61352
4223	346	35.16.16.2010	Bendung	DESA	61352
4224	346	35.16.16.2011	Mojolebak	DESA	61352
4225	346	35.16.16.2012	Parengan	DESA	61352
4226	346	35.16.16.2013	Jetis	DESA	61352
4227	346	35.16.16.2014	Perning	DESA	61352
4228	346	35.16.16.2015	Sidorejo	DESA	61352
4229	346	35.16.16.2016	Lakardowo	DESA	61352
4230	347	35.16.17.2001	Cendoro	DESA	61354
4231	347	35.16.17.2002	Simongagrok	DESA	61354
4232	347	35.16.17.2003	Sumberwuluh	DESA	61354
4233	347	35.16.17.2004	Talunblandong	DESA	61354
4234	347	35.16.17.2005	Cinandang	DESA	61354
4235	347	35.16.17.2006	Gunungsari	DESA	61354
4236	347	35.16.17.2007	Dawarblandong	DESA	61354
4237	347	35.16.17.2008	Pulorejo	DESA	61354
4238	347	35.16.17.2009	Jatirowo	DESA	61354
4239	347	35.16.17.2010	Suru	DESA	61354
4240	347	35.16.17.2011	Bangeran	DESA	61354
4241	347	35.16.17.2012	Pucuk	DESA	61354
4242	347	35.16.17.2013	Banyulegi	DESA	61354
4243	347	35.16.17.2014	Gunungan	DESA	61354
4244	347	35.16.17.2015	Brayublandong	DESA	61354
4245	347	35.16.17.2016	Madureso	DESA	61354
4246	347	35.16.17.2017	Temuireng	DESA	61354
4247	347	35.16.17.2018	Randegan	DESA	61354
4248	348	35.16.18.2001	Sadartengah	DESA	61364
4249	348	35.16.18.2002	Lengkong	DESA	61364
4250	348	35.16.18.2003	Kepuhanyar	DESA	61364
4251	348	35.16.18.2004	Sumberjati	DESA	61364
4252	348	35.16.18.2005	Gebangmalang	DESA	61364
4253	348	35.16.18.2006	Jabon	DESA	61364
4254	348	35.16.18.2008	Ngarjo	DESA	61364
4255	348	35.16.18.2009	Wunut	DESA	61364
4256	348	35.16.18.2010	Kwedenkembar	DESA	61364
4257	348	35.16.18.2011	Jumeneng	DESA	61364
4258	348	35.16.18.2012	Kwatu	DESA	61364
4259	348	35.16.18.2013	Gayaman	DESA	61364
4260	349	35.17.01.2001	Jantiganggong	DESA	61461
4261	349	35.17.01.2002	Kepuhkajang	DESA	61461
4262	349	35.17.01.2003	Sumberagung	DESA	61461
4263	349	35.17.01.2004	Pagerwojo	DESA	61461
4264	349	35.17.01.2005	Perak	DESA	61461
4265	349	35.17.01.2006	Sembung	DESA	61461
4266	349	35.17.01.2007	Glagahan	DESA	61461
4267	349	35.17.01.2008	Kalangsemanding	DESA	61461
4268	349	35.17.01.2009	Gadingmangu	DESA	61461
4269	349	35.17.01.2010	Plosogenuk	DESA	61461
4270	349	35.17.01.2011	Sukorejo	DESA	61461
4271	349	35.17.01.2012	Temuwulan	DESA	61461
4272	349	35.17.01.2013	Cangkringrandu	DESA	61461
4273	350	35.17.02.2001	Pucangro	DESA	61463
4274	350	35.17.02.2002	Kedungturi	DESA	61463
4275	350	35.17.02.2003	Japanan	DESA	61463
4276	350	35.17.02.2004	Blimbing	DESA	61463
4277	350	35.17.02.2005	Mentaos	DESA	61463
4278	350	35.17.02.2006	Sukoiber	DESA	61463
4279	350	35.17.02.2007	Sukopinggir	DESA	61463
4280	350	35.17.02.2008	Bugasur Kedaleman	DESA	61463
4281	350	35.17.02.2009	Gudo	DESA	61463
4282	350	35.17.02.2010	Pesanggrahan	DESA	61463
4283	350	35.17.02.2011	Wangkalkepuh	DESA	61463
4284	350	35.17.02.2012	Krembangan	DESA	61463
4285	350	35.17.02.2013	Sepanyul	DESA	61463
4286	350	35.17.02.2014	Godong	DESA	61463
4287	350	35.17.02.2015	Mejoyolosari	DESA	61463
4288	350	35.17.02.2016	Plumbon Gambang	DESA	61463
4289	350	35.17.02.2017	Gempollegundi	DESA	61463
4290	350	35.17.02.2018	Tanggungan	DESA	61463
4291	351	35.17.03.2001	Jombok	DESA	61473
4292	351	35.17.03.2002	Genukwatu	DESA	61473
4293	351	35.17.03.2003	Rejoagung	DESA	61473
4294	351	35.17.03.2004	Kauman	DESA	61473
4295	351	35.17.03.2005	Ngoro	DESA	61473
4296	351	35.17.03.2006	Badang	DESA	61473
4297	351	35.17.03.2007	Pulorejo	DESA	61473
4298	351	35.17.03.2008	Banyuarang	DESA	61473
4299	351	35.17.03.2009	Sidowarek	DESA	61473
4300	351	35.17.03.2010	Gajah	DESA	61473
4301	351	35.17.03.2011	Kesamben	DESA	61473
4302	351	35.17.03.2012	Kertorejo	DESA	61473
4303	351	35.17.03.2013	Sugihwaras	DESA	61473
4304	352	35.17.04.2001	Kebondalem	DESA	61474
4305	352	35.17.04.2002	Mundusewu	DESA	61474
4306	352	35.17.04.2003	Pakel	DESA	61474
4307	352	35.17.04.2004	Karangan	DESA	61474
4308	352	35.17.04.2005	Ngampungan	DESA	61474
4309	352	35.17.04.2006	Jenisgelaran	DESA	61474
4310	352	35.17.04.2007	Bareng	DESA	61474
4311	352	35.17.04.2008	Tebel	DESA	61474
4312	352	35.17.04.2009	Mojotengah	DESA	61474
4313	352	35.17.04.2010	Banjaragung	DESA	61474
4314	352	35.17.04.2011	Nglebak	DESA	61474
4315	352	35.17.04.2012	Ngrimbi	DESA	61474
4316	352	35.17.04.2013	Pulosari	DESA	61474
4317	353	35.17.05.2001	Galengdowo	DESA	61476
4318	353	35.17.05.2002	Wonomerto	DESA	61476
4319	353	35.17.05.2003	Jarak	DESA	61476
4320	353	35.17.05.2004	Sambirejo	DESA	61476
4321	353	35.17.05.2005	Wonosalam	DESA	61476
4322	353	35.17.05.2006	Carangwulung	DESA	61476
4323	353	35.17.05.2007	Wonokerto	DESA	61476
4324	353	35.17.05.2008	Sumberjo	DESA	61476
4325	353	35.17.05.2009	Panglungan	DESA	61476
4326	354	35.17.06.2001	Kedunglumpang	DESA	61482
4327	354	35.17.06.2002	Dukuhmojo	DESA	61482
4328	354	35.17.06.2003	Karangwinongan	DESA	61482
4329	354	35.17.06.2004	Kademangan	DESA	61482
4330	354	35.17.06.2005	Janti	DESA	61482
4331	354	35.17.06.2006	Tejo	DESA	61482
4332	354	35.17.06.2007	Gambiran	DESA	61482
4333	354	35.17.06.2008	Kauman	DESA	61482
4334	354	35.17.06.2009	Mojotrisno	DESA	61482
4335	354	35.17.06.2010	Tanggalrejo	DESA	61482
4336	354	35.17.06.2011	Dukuhdimoro	DESA	61482
4337	354	35.17.06.2012	Miagan	DESA	61482
4338	354	35.17.06.2013	Mancilan	DESA	61482
4339	354	35.17.06.2014	Betek	DESA	61482
4340	354	35.17.06.2015	Karobelah	DESA	61482
4341	354	35.17.06.2016	Murukan	DESA	61482
4342	354	35.17.06.2017	Johowinong	DESA	61482
4343	354	35.17.06.2018	Seketi	DESA	61482
4344	355	35.17.07.2001	Kedungpari	DESA	61475
4345	355	35.17.07.2002	Karanglo	DESA	61475
4346	355	35.17.07.2003	Latsari	DESA	61475
4347	355	35.17.07.2004	Mojowarno	DESA	61475
4348	355	35.17.07.2005	Penggaron	DESA	61475
4349	355	35.17.07.2006	Mojoduwur	DESA	61475
4350	355	35.17.07.2007	Mojowangi	DESA	61475
4351	355	35.17.07.2008	Gondek	DESA	61475
4352	355	35.17.07.2009	Gedangan	DESA	61475
4353	355	35.17.07.2010	Mojojejer	DESA	61475
4354	355	35.17.07.2011	Japanan	DESA	61475
4355	355	35.17.07.2012	Menganto	DESA	61475
4356	355	35.17.07.2013	Grobogan	DESA	61475
4357	355	35.17.07.2014	Rejoslamet	DESA	61475
4358	355	35.17.07.2015	Selorejo	DESA	61475
4359	355	35.17.07.2016	Sidokerto	DESA	61475
4360	355	35.17.07.2017	Sukomulyo	DESA	61475
4361	355	35.17.07.2018	Catakgayam	DESA	61475
4362	355	35.17.07.2019	Wringinpitu	DESA	61475
4363	356	35.17.08.2001	Kayangan	DESA	61471
4364	356	35.17.08.2002	Puton	DESA	61471
4365	356	35.17.08.2003	Bendet	DESA	61471
4366	356	35.17.08.2004	Bulurejo	DESA	61471
4367	356	35.17.08.2005	Grogol	DESA	61471
4368	356	35.17.08.2006	Jatirejo	DESA	61471
4369	356	35.17.08.2007	Cukir	DESA	61471
4370	356	35.17.08.2008	Kwaron	DESA	61471
4371	356	35.17.08.2009	Watugaluh	DESA	61471
4372	356	35.17.08.2010	Pundong	DESA	61471
4373	356	35.17.08.2011	Diwek	DESA	61471
4374	356	35.17.08.2012	Bandung	DESA	61471
4375	356	35.17.08.2013	Kedawong	DESA	61471
4376	356	35.17.08.2014	Ngudirejo	DESA	61471
4377	356	35.17.08.2015	Ceweng	DESA	61471
4378	356	35.17.08.2016	Balongbesuk	DESA	61471
4379	356	35.17.08.2017	Pandanwangi	DESA	61471
4380	356	35.17.08.2018	Brambang	DESA	61471
4381	356	35.17.08.2019	Jatipelem	DESA	61471
4382	356	35.17.08.2020	Keras	DESA	61471
4383	357	35.17.09.1002	Jombatan	KELURAHAN	61419
4384	357	35.17.09.1004	Kaliwungu	KELURAHAN	61419
4385	357	35.17.09.1005	Jelakombo	KELURAHAN	61412
4386	357	35.17.09.1006	Kepanjen	KELURAHAN	61411
4387	357	35.17.09.2001	Mojongapit	DESA	61413
4388	357	35.17.09.2003	Plandi	DESA	61412
4389	357	35.17.09.2007	Kepatihan	DESA	61417
4390	357	35.17.09.2008	Pulolor	DESA	61417
4391	357	35.17.09.2009	Sengon	DESA	61418
4392	357	35.17.09.2010	Tunggorono	DESA	61419
4393	357	35.17.09.2011	Denanyar	DESA	61416
4394	357	35.17.09.2012	Jombang	DESA	61415
4395	357	35.17.09.2013	Candimulyo	DESA	61419
4396	357	35.17.09.2014	Tambakrejo	DESA	61419
4397	357	35.17.09.2015	Banjardowo	DESA	61419
4398	357	35.17.09.2016	Sambongdukuh	DESA	61419
4399	357	35.17.09.2017	Dapurkejambon	DESA	61419
4400	357	35.17.09.2018	Jabon	DESA	61418
4401	357	35.17.09.2019	Plosogeneng	DESA	61416
4402	357	35.17.09.2020	Sumberjo	DESA	61419
4403	358	35.17.10.2001	Peterongan	DESA	61481
4404	358	35.17.10.2002	Keplaksari	DESA	61481
4405	358	35.17.10.2003	Kepuhkembeng	DESA	61481
4406	358	35.17.10.2004	Mancar	DESA	61481
4407	358	35.17.10.2005	Tugusumberjo	DESA	61481
4408	358	35.17.10.2006	Morosunggingan	DESA	61481
4409	358	35.17.10.2007	Kebontemu	DESA	61481
4410	358	35.17.10.2008	Dukuhklopo	DESA	61481
4411	358	35.17.10.2009	Tanjunggunung	DESA	61481
4412	358	35.17.10.2010	Bongkot	DESA	61481
4413	358	35.17.10.2011	Senden	DESA	61481
4414	358	35.17.10.2012	Ngrandulor	DESA	61481
4415	358	35.17.10.2013	Tengaran	DESA	61481
4416	358	35.17.10.2014	Sumberagung	DESA	61481
4417	359	35.17.11.2001	Plosokerep	DESA	61483
4418	359	35.17.11.2002	Jogoloyo	DESA	61483
4419	359	35.17.11.2003	Palrejo	DESA	61483
4420	359	35.17.11.2004	Plemahan	DESA	61483
4421	359	35.17.11.2005	Brudu	DESA	61483
4422	359	35.17.11.2006	Badas	DESA	61483
4423	359	35.17.11.2007	Nglele	DESA	61483
4424	359	35.17.11.2008	Trawasan	DESA	61483
4425	359	35.17.11.2009	Sebani	DESA	61483
4426	359	35.17.11.2010	Mlaras	DESA	61483
4427	359	35.17.11.2011	Segodorejo	DESA	61483
4428	359	35.17.11.2012	Kedungpapar	DESA	61483
4429	359	35.17.11.2013	Sumobito	DESA	61483
4430	359	35.17.11.2014	Curahmalang	DESA	61483
4431	359	35.17.11.2015	Budugsidorejo	DESA	61483
4432	359	35.17.11.2016	Kendalsari	DESA	61483
4433	359	35.17.11.2017	Talunkidul	DESA	61483
4434	359	35.17.11.2018	Madiopuro	DESA	61483
4435	359	35.17.11.2019	Bakalan	DESA	61483
4436	359	35.17.11.2020	Gedangan	DESA	61483
4437	359	35.17.11.2021	Mentoro	DESA	61483
4438	360	35.17.12.2001	Kedungbetik	DESA	61484
4439	360	35.17.12.2002	Kedungmlati	DESA	61484
4440	360	35.17.12.2003	Watudakon	DESA	61484
4441	360	35.17.12.2004	Carangrejo	DESA	61484
4442	360	35.17.12.2005	Jombok	DESA	61484
4443	360	35.17.12.2006	Blimbing	DESA	61484
4444	360	35.17.12.2007	Wuluh	DESA	61484
4445	360	35.17.12.2008	Pojokrejo	DESA	61484
4446	360	35.17.12.2009	Kesamben	DESA	61484
4447	360	35.17.12.2010	Podoroto	DESA	61484
4448	360	35.17.12.2011	Jombatan	DESA	61484
4449	360	35.17.12.2012	Pojokkulon	DESA	61484
4450	360	35.17.12.2013	Gumulan	DESA	61484
4451	360	35.17.12.2014	Jatiduwur	DESA	61484
4452	361	35.17.13.2001	Mojokrapak	DESA	61452
4453	361	35.17.13.2002	Pesantren	DESA	61452
4454	361	35.17.13.2003	Tampingmojo	DESA	61452
4455	361	35.17.13.2004	Kalikejambon	DESA	61452
4456	361	35.17.13.2005	Kedunglosari	DESA	61452
4457	361	35.17.13.2006	Kedungotok	DESA	61452
4458	361	35.17.13.2007	Tembelang	DESA	61452
4459	361	35.17.13.2008	Sentul	DESA	61452
4460	361	35.17.13.2009	Gabusbanaran	DESA	61452
4461	361	35.17.13.2010	Pulorejo	DESA	61452
4462	361	35.17.13.2011	Rejosopinggir	DESA	61452
4463	361	35.17.13.2012	Jatiwates	DESA	61452
4464	361	35.17.13.2013	Kepuhdoko	DESA	61452
4465	361	35.17.13.2014	Pulogedang	DESA	61452
4466	361	35.17.13.2015	Bedahlawak	DESA	61452
4467	362	35.17.14.2001	Tanggungkramat	DESA	61453
4468	362	35.17.14.2002	Rejoagung	DESA	61453
4469	362	35.17.14.2003	Losari	DESA	61453
4470	362	35.17.14.2004	Ploso	DESA	61453
4471	362	35.17.14.2005	Jatigedong	DESA	61453
4472	362	35.17.14.2006	Daditunggal	DESA	61453
4473	362	35.17.14.2007	Gedongombo	DESA	61453
4474	362	35.17.14.2008	Jatibanjar	DESA	61453
4475	362	35.17.14.2009	Pagertanjung	DESA	61453
4476	362	35.17.14.2010	Pandanblole	DESA	61453
4477	362	35.17.14.2011	Kedungdowo	DESA	61453
4478	362	35.17.14.2012	Kebonagung	DESA	61453
4479	362	35.17.14.2013	Bawangan	DESA	61453
4480	363	35.17.15.2001	Klitih	DESA	61456
4481	363	35.17.15.2002	Plabuhan	DESA	61456
4482	363	35.17.15.2003	Kampungbaru	DESA	61456
4483	363	35.17.15.2004	Gebangbunder	DESA	61456
4484	363	35.17.15.2005	Jatimlerek	DESA	61456
4485	363	35.17.15.2006	Karangmojo	DESA	61456
4486	363	35.17.15.2007	Plandaan	DESA	61456
4487	363	35.17.15.2008	Bangsri	DESA	61456
4488	363	35.17.15.2009	Purisemanding	DESA	61456
4489	363	35.17.15.2010	Tondowulan	DESA	61456
4490	363	35.17.15.2011	Darurejo	DESA	61456
4491	363	35.17.15.2012	Sumberjo	DESA	61456
4492	363	35.17.15.2013	Jiporapah	DESA	61456
4493	364	35.17.16.2001	Marmoyo	DESA	61455
4494	364	35.17.16.2002	Tanjungwadung	DESA	61455
4495	364	35.17.16.2003	Mangunan	DESA	61455
4496	364	35.17.16.2004	Kabuh	DESA	61455
4497	364	35.17.16.2005	Kedungjati	DESA	61455
4498	364	35.17.16.2006	Banjardowo	DESA	61455
4499	364	35.17.16.2007	Karangpakis	DESA	61455
4500	364	35.17.16.2008	Sumberingin	DESA	61455
4501	364	35.17.16.2009	Sumbergondang	DESA	61455
4502	364	35.17.16.2010	Kauman	DESA	61455
4503	364	35.17.16.2011	Munungkerep	DESA	61455
4504	364	35.17.16.2012	Genenganjasem	DESA	61455
4505	364	35.17.16.2013	Manduro	DESA	61455
4506	364	35.17.16.2014	Sukodadi	DESA	61455
4507	364	35.17.16.2015	Pengampon	DESA	61455
4508	364	35.17.16.2016	Sumberaji	DESA	61455
4509	365	35.17.17.2001	Sidokaton	DESA	61454
4510	365	35.17.17.2002	Tapen	DESA	61454
4511	365	35.17.17.2003	Bakalanrayung	DESA	61454
4512	365	35.17.17.2004	Randuwatang	DESA	61454
4513	365	35.17.17.2005	Sumberteguh	DESA	61454
4514	365	35.17.17.2006	Menturus	DESA	61454
4515	365	35.17.17.2007	Kudubanjar	DESA	61454
4516	365	35.17.17.2008	Made	DESA	61454
4517	365	35.17.17.2009	Kepuhrejo	DESA	61454
4518	365	35.17.17.2010	Bendungan	DESA	61454
4519	365	35.17.17.2011	Katemas	DESA	61454
4520	366	35.17.18.2001	Bandarkedungmulyo	DESA	61462
4521	366	35.17.18.2002	Mojokambang	DESA	61462
4522	366	35.17.18.2003	Barongsawahan	DESA	61462
4523	366	35.17.18.2004	Kayen	DESA	61462
4524	366	35.17.18.2005	Gondangmanis	DESA	61462
4525	366	35.17.18.2006	Brodot	DESA	61462
4526	366	35.17.18.2007	Pucangsimo	DESA	61462
4527	366	35.17.18.2008	Banjarsari	DESA	61462
4528	366	35.17.18.2009	Brangkal	DESA	61462
4529	366	35.17.18.2010	Karangdagangan	DESA	61462
4530	366	35.17.18.2011	Tinggar	DESA	61462
4531	367	35.17.19.2001	Jogoroto	DESA	61485
4532	367	35.17.19.2002	Jarakkulon	DESA	61485
4533	367	35.17.19.2003	Alang-alang Caruban	DESA	61485
4534	367	35.17.19.2004	Sukosari	DESA	61485
4535	367	35.17.19.2005	Sawiji	DESA	61485
4536	367	35.17.19.2006	Mayangan	DESA	61485
4537	367	35.17.19.2007	Sumbermulyo	DESA	61485
4538	367	35.17.19.2008	Ngumpul	DESA	61485
4539	367	35.17.19.2009	Tambar	DESA	61485
4540	367	35.17.19.2010	Janti	DESA	61485
4541	367	35.17.19.2011	Sambirejo	DESA	61485
4542	368	35.17.20.2001	Turipinggir	DESA	61457
4543	368	35.17.20.2002	Gongseng	DESA	61457
4544	368	35.17.20.2003	Megaluh	DESA	61457
4545	368	35.17.20.2004	Sudimoro	DESA	61457
4546	368	35.17.20.2005	Balongsari	DESA	61457
4547	368	35.17.20.2006	Sumbersari	DESA	61457
4548	368	35.17.20.2007	Ngogri	DESA	61457
4549	368	35.17.20.2008	Sidomulyo	DESA	61457
4550	368	35.17.20.2009	Balonggemek	DESA	61457
4551	368	35.17.20.2010	Dukuharum	DESA	61457
4552	368	35.17.20.2011	Sumberagung	DESA	61457
4553	368	35.17.20.2012	Pacarpeluk	DESA	61457
4554	368	35.17.20.2013	Kedungrejo	DESA	61457
4555	369	35.17.21.2001	Ketapangkuning	DESA	61450
4556	369	35.17.21.2002	Keboan	DESA	61450
4557	369	35.17.21.2003	Kedungbogo	DESA	61450
4558	369	35.17.21.2004	Ngusikan	DESA	61450
4559	369	35.17.21.2005	Sumbernongko	DESA	61450
4560	369	35.17.21.2006	Cupak	DESA	61450
4561	369	35.17.21.2007	Manunggal	DESA	61450
4562	369	35.17.21.2008	Ngampel	DESA	61450
4563	369	35.17.21.2009	Mojodanu	DESA	61450
4564	369	35.17.21.2010	Kromong	DESA	61450
4565	369	35.17.21.2011	Asemgede	DESA	61450
4566	370	35.18.01.2001	Bendolo	DESA	64475
4567	370	35.18.01.2002	Sawahan	DESA	64475
4568	370	35.18.01.2003	Ngliman	DESA	64475
4569	370	35.18.01.2004	Bareng	DESA	64475
4570	370	35.18.01.2005	Sidorejo	DESA	64475
4571	370	35.18.01.2006	Duren	DESA	64475
4572	370	35.18.01.2007	Siwalan	DESA	64475
4573	370	35.18.01.2008	Margopatut	DESA	64475
4574	370	35.18.01.2009	Kebonagung	DESA	64475
4575	371	35.18.02.2001	Kuncir	DESA	64474
4576	371	35.18.02.2002	Kepel	DESA	64474
4577	371	35.18.02.2003	Suru	DESA	64474
4578	371	35.18.02.2004	Ngetos	DESA	64474
4579	371	35.18.02.2005	Klodan	DESA	64474
4580	371	35.18.02.2006	Mojoduwur	DESA	64474
4581	371	35.18.02.2007	Kweden	DESA	64474
4582	371	35.18.02.2008	Blongko	DESA	64474
4583	371	35.18.02.2009	Oro-oro Ombo	DESA	64474
4584	372	35.18.03.2001	Salamrojo	DESA	64473
4585	372	35.18.03.2002	Cepoko	DESA	64473
4586	372	35.18.03.2003	Maguan	DESA	64473
4587	372	35.18.03.2004	Semare	DESA	64473
4588	372	35.18.03.2005	Berbek	DESA	64473
4589	372	35.18.03.2006	Mlilir	DESA	64473
4590	372	35.18.03.2007	Bendungrejo	DESA	64473
4591	372	35.18.03.2008	Sengkut	DESA	64473
4592	372	35.18.03.2009	Ngrawan	DESA	64473
4593	372	35.18.03.2010	Sumberwindu	DESA	64473
4594	372	35.18.03.2011	Kacangan	DESA	64473
4595	372	35.18.03.2012	Sendangbumen	DESA	64473
4596	372	35.18.03.2013	Patranrejo	DESA	64473
4597	372	35.18.03.2014	Sumberurip	DESA	64473
4598	372	35.18.03.2015	Bulu	DESA	64473
4599	372	35.18.03.2016	Grojogan	DESA	64473
4600	372	35.18.03.2017	Tiripan	DESA	64473
4601	372	35.18.03.2018	Balongrejo	DESA	64473
4602	372	35.18.03.2019	Sonopatik	DESA	64473
4603	373	35.18.04.2001	Tanjungrejo	DESA	64471
4604	373	35.18.04.2002	Sombron	DESA	64471
4605	373	35.18.04.2003	Genjeng	DESA	64471
4606	373	35.18.04.2004	Karangsono	DESA	64471
4607	373	35.18.04.2005	Ngepeh	DESA	64471
4608	373	35.18.04.2006	Godean	DESA	64471
4609	373	35.18.04.2007	Patihan	DESA	64471
4610	373	35.18.04.2008	Mungkung	DESA	64471
4611	373	35.18.04.2009	Sekaran	DESA	64471
4612	373	35.18.04.2010	Loceret	DESA	64471
4613	373	35.18.04.2011	Jatirejo	DESA	64471
4614	373	35.18.04.2012	Tempel Wetan	DESA	64471
4615	373	35.18.04.2013	Tekenglagahan	DESA	64471
4616	373	35.18.04.2014	Gejagan	DESA	64471
4617	373	35.18.04.2015	Candirejo	DESA	64471
4618	373	35.18.04.2016	Sukorejo	DESA	64471
4619	373	35.18.04.2017	Kwagean	DESA	64471
4620	373	35.18.04.2018	Kenep	DESA	64471
4621	373	35.18.04.2019	Putukrejo	DESA	64471
4622	373	35.18.04.2020	Nglaban	DESA	64471
4623	373	35.18.04.2021	Macanan	DESA	64471
4624	373	35.18.04.2022	Bajulan	DESA	64471
4625	374	35.18.05.2001	Jampes	DESA	64472
4626	374	35.18.05.2002	Mlandangan	DESA	64472
4627	374	35.18.05.2003	Gondang	DESA	64451
4628	374	35.18.05.2004	Jatigreges	DESA	64472
4629	374	35.18.05.2005	Joho	DESA	64472
4630	374	35.18.05.2006	Sanan	DESA	64472
4631	374	35.18.05.2007	Pacekulon	DESA	64472
4632	374	35.18.05.2008	Cerme	DESA	64472
4633	374	35.18.05.2009	Babadan	DESA	64472
4634	374	35.18.05.2010	Batembat	DESA	64472
4635	374	35.18.05.2011	Banaran	DESA	64472
4636	374	35.18.05.2012	Bodor	DESA	64472
4637	374	35.18.05.2013	Pacewetan	DESA	64472
4638	374	35.18.05.2014	Jetis	DESA	64472
4639	374	35.18.05.2015	Gemenggeng	DESA	64472
4640	374	35.18.05.2016	Kecubung	DESA	64472
4641	374	35.18.05.2017	Plosoharjo	DESA	64472
4642	374	35.18.05.2018	Kepanjen	DESA	64472
4643	375	35.18.06.2001	Gondanglegi	DESA	64484
4644	375	35.18.06.2002	Singkalanyar	DESA	64484
4645	375	35.18.06.2003	Mojoagung	DESA	64484
4646	375	35.18.06.2004	Bandung	DESA	64484
4647	375	35.18.06.2005	Nglawak	DESA	64484
4648	375	35.18.06.2006	Baleturi	DESA	64484
4649	375	35.18.06.2007	Tegaron	DESA	64484
4650	375	35.18.06.2008	Tanjungtani	DESA	64484
4651	375	35.18.06.2009	Sanggrahan	DESA	64484
4652	375	35.18.06.2010	Rowoharjo	DESA	64484
4653	375	35.18.06.2011	Sugihwaras	DESA	64484
4654	375	35.18.06.2012	Watudandang	DESA	64484
4655	375	35.18.06.2013	Sono Ageng	DESA	64484
4656	375	35.18.06.2014	Kurungrejo	DESA	64484
4657	376	35.18.07.2001	Cengkok	DESA	64395
4658	376	35.18.07.2002	Tanjungkalang	DESA	64395
4659	376	35.18.07.2003	Juwet	DESA	64395
4660	376	35.18.07.2004	Kelutan	DESA	64395
4661	376	35.18.07.2005	Ngronggot	DESA	64395
4662	376	35.18.07.2006	Mojokendil	DESA	64395
4663	376	35.18.07.2007	Betet	DESA	64395
4664	376	35.18.07.2008	Kaloran	DESA	64395
4665	376	35.18.07.2009	Banjarsari	DESA	64395
4666	376	35.18.07.2010	Dadapan	DESA	64395
4667	376	35.18.07.2011	Trayang	DESA	64395
4668	376	35.18.07.2012	Kalianyar	DESA	64395
4669	376	35.18.07.2013	Klurahan	DESA	64395
4670	377	35.18.08.1011	Banaran	KELURAHAN	64311
4671	377	35.18.08.2001	Drenges	DESA	64315
4672	377	35.18.08.2002	Juwono	DESA	64315
4673	377	35.18.08.2003	Bangsri	DESA	64315
4674	377	35.18.08.2004	Kalianyar	DESA	64315
4675	377	35.18.08.2005	Tanjung	DESA	64315
4676	377	35.18.08.2006	Nglawak	DESA	64315
4677	377	35.18.08.2007	Kepuh	DESA	64315
4678	377	35.18.08.2008	Tembarak	DESA	64315
4679	377	35.18.08.2009	Pelem	DESA	64314
4680	377	35.18.08.2010	Kutorejo	DESA	64313
4681	377	35.18.08.2012	Lambangkuning	DESA	64315
4682	377	35.18.08.2013	Pandantoyo	DESA	64315
4683	377	35.18.08.2014	Kudu	DESA	64312
4684	378	35.18.09.2001	Bukur	DESA	64391
4685	378	35.18.09.2002	Babadan	DESA	64391
4686	378	35.18.09.2003	Ngepung	DESA	64391
4687	378	35.18.09.2004	Pisang	DESA	64391
4688	378	35.18.09.2005	Lestari	DESA	64391
4689	378	35.18.09.2006	Pecuk	DESA	64391
4690	378	35.18.09.2007	Patianrowo	DESA	64391
4691	378	35.18.09.2008	Pakuncen	DESA	64391
4692	378	35.18.09.2009	Rowomarto	DESA	64391
4693	378	35.18.09.2010	Ngrombot	DESA	64391
4694	378	35.18.09.2011	Tirtobinangun	DESA	64391
4695	379	35.18.10.2001	Sambiroto	DESA	64394
4696	379	35.18.10.2002	Gebangkerep	DESA	64394
4697	379	35.18.10.2003	Baron	DESA	64394
4698	379	35.18.10.2004	Waung	DESA	64394
4699	379	35.18.10.2005	Kemlokolegi	DESA	64394
4700	379	35.18.10.2006	Kemaduh	DESA	64394
4701	379	35.18.10.2007	Garu	DESA	64394
4702	379	35.18.10.2008	Jekek	DESA	64394
4703	379	35.18.10.2009	Katerban	DESA	64394
4704	379	35.18.10.2010	Mabung	DESA	64394
4705	379	35.18.10.2011	Jambi	DESA	64394
4706	380	35.18.11.1011	Tanjunganom	KELURAHAN	64482
4707	380	35.18.11.1013	Warujayeng	KELURAHAN	64482
4708	380	35.18.11.2001	Kedungombo	DESA	64482
4709	380	35.18.11.2002	Sumberkepuh	DESA	64482
4710	380	35.18.11.2003	Wates	DESA	64482
4711	380	35.18.11.2004	Malangsari	DESA	64482
4712	380	35.18.11.2005	Getas	DESA	64482
4713	380	35.18.11.2006	Sonobekel	DESA	64482
4714	380	35.18.11.2007	Ngadirejo	DESA	64482
4715	380	35.18.11.2008	Banjaranyar	DESA	64482
4716	380	35.18.11.2009	Sidoharjo	DESA	64482
4717	380	35.18.11.2010	Kampungbaru	DESA	64482
4718	380	35.18.11.2012	Jogomerto	DESA	64482
4719	380	35.18.11.2014	Kedungrejo	DESA	64482
4720	380	35.18.11.2015	Sambirejo	DESA	64482
4721	380	35.18.11.2016	Demangan	DESA	64482
4722	381	35.18.12.1002	Kapas	KELURAHAN	64481
4723	381	35.18.12.1007	Sukomoro	KELURAHAN	64481
4724	381	35.18.12.2001	Sumengko	DESA	64481
4725	381	35.18.12.2003	Blitaran	DESA	64481
4726	381	35.18.12.2004	Kedungsoko	DESA	64481
4727	381	35.18.12.2005	Nglundo	DESA	64481
4728	381	35.18.12.2006	Bungur	DESA	64481
4729	381	35.18.12.2008	Pehserut	DESA	64481
4730	381	35.18.12.2009	Ngrami	DESA	64481
4731	381	35.18.12.2010	Bagor Wetan	DESA	64481
4732	381	35.18.12.2011	Putren	DESA	64481
4733	381	35.18.12.2012	Ngrengket	DESA	64481
4734	382	35.18.13.1001	Jatirejo	KELURAHAN	64416
4735	382	35.18.13.1002	Ploso	KELURAHAN	64417
4736	382	35.18.13.1003	Payaman	KELURAHAN	64418
4737	382	35.18.13.1004	Kramat	KELURAHAN	64419
4738	382	35.18.13.1005	Ganung Kidul	KELURAHAN	64419
4739	382	35.18.13.1006	Werungotok	KELURAHAN	64419
4740	382	35.18.13.1007	Mangundikaran	KELURAHAN	64419
4741	382	35.18.13.1008	Kauman	KELURAHAN	64411
4742	382	35.18.13.1009	Kartoharjo	KELURAHAN	64416
4743	382	35.18.13.1010	Cangkringan	KELURAHAN	64415
4744	382	35.18.13.1011	Bogo	KELURAHAN	64415
4745	382	35.18.13.1012	Ringinanom	KELURAHAN	64419
4746	382	35.18.13.1013	Begadung	KELURAHAN	64413
4747	382	35.18.13.2014	Kedungdowo	DESA	64419
4748	382	35.18.13.2015	Balongpacul	DESA	64419
4749	383	35.18.14.1014	Guyangan	KELURAHAN	64461
4750	383	35.18.14.1015	Kedondong	KELURAHAN	64461
4751	383	35.18.14.2001	Balongrejo	DESA	64461
4752	383	35.18.14.2002	Girirejo	DESA	64461
4753	383	35.18.14.2003	Pesudukuh	DESA	64461
4754	383	35.18.14.2004	Sekarputih	DESA	64461
4755	383	35.18.14.2005	Buduran	DESA	64461
4756	383	35.18.14.2006	Ngumpul	DESA	64461
4757	383	35.18.14.2007	Bagor Kulon	DESA	64461
4758	383	35.18.14.2008	Petak	DESA	64461
4759	383	35.18.14.2009	Paron	DESA	64461
4760	383	35.18.14.2010	Karang Tengah	DESA	64461
4761	383	35.18.14.2011	Selorejo	DESA	64461
4762	383	35.18.14.2012	Gandu	DESA	64461
4763	383	35.18.14.2013	Kerepkidul	DESA	64461
4764	383	35.18.14.2016	Kutorejo	DESA	64461
4765	383	35.18.14.2017	Sugihwaras	DESA	64461
4766	383	35.18.14.2018	Gemenggeng	DESA	64461
4767	383	35.18.14.2019	Kendalrejo	DESA	64461
4768	383	35.18.14.2020	Banaran Kulon	DESA	64461
4769	383	35.18.14.2021	Banaran Wetan	DESA	64461
4770	384	35.18.15.2001	Sudimoroharjo	DESA	64462
4771	384	35.18.15.2002	Wilangan	DESA	64462
4772	384	35.18.15.2003	Ngadipiro	DESA	64462
4773	384	35.18.15.2004	Mancon	DESA	64462
4774	384	35.18.15.2005	Ngudikan	DESA	64462
4775	384	35.18.15.2006	Sukoharjo	DESA	64462
4776	385	35.18.16.2001	Gempol	DESA	64453
4777	385	35.18.16.2002	Mungkung	DESA	64453
4778	385	35.18.16.2003	Setren	DESA	64453
4779	385	35.18.16.2004	Sukorejo	DESA	64453
4780	385	35.18.16.2005	Sidokare	DESA	64453
4781	385	35.18.16.2006	Mojorembun	DESA	64453
4782	385	35.18.16.2007	Ngadiboyo	DESA	64453
4783	385	35.18.16.2008	Rejoso	DESA	64453
4784	385	35.18.16.2009	Klagen	DESA	64453
4785	385	35.18.16.2010	Jatirejo	DESA	64453
4786	385	35.18.16.2011	Mlorah	DESA	64453
4787	385	35.18.16.2012	Puhkerep	DESA	64453
4788	385	35.18.16.2013	Talun	DESA	64453
4789	385	35.18.16.2014	Ngangkatan	DESA	64453
4790	385	35.18.16.2015	Talang	DESA	64453
4791	385	35.18.16.2016	Banjarejo	DESA	64453
4792	385	35.18.16.2017	Sambikerep	DESA	64453
4793	385	35.18.16.2018	Musir Lor	DESA	64453
4794	385	35.18.16.2019	Musir Kidul	DESA	64453
4795	385	35.18.16.2020	Wengkal	DESA	64453
4796	385	35.18.16.2021	Jintel	DESA	64453
4797	385	35.18.16.2022	Kedungpadang	DESA	64453
4798	385	35.18.16.2023	Tritik	DESA	64453
4799	385	35.18.16.2024	Bendoasri	DESA	64453
4800	386	35.18.17.2001	Sumberjo	DESA	64451
4801	386	35.18.17.2002	Nglinggo	DESA	64451
4802	386	35.18.17.2003	Mojoseto	DESA	64451
4803	386	35.18.17.2004	Karangsemi	DESA	64451
4804	386	35.18.17.2005	Senjayan	DESA	64451
4805	386	35.18.17.2006	Kedungglugu	DESA	64451
4806	386	35.18.17.2007	Ja'an	DESA	64451
4807	386	35.18.17.2008	Sumberagung	DESA	64451
4808	386	35.18.17.2009	Ketawang	DESA	64451
4809	386	35.18.17.2010	Ngujung	DESA	64451
4810	386	35.18.17.2011	Sanggrahan	DESA	64451
4811	386	35.18.17.2012	Balonggebang	DESA	64451
4812	386	35.18.17.2013	Pandean	DESA	64451
4813	386	35.18.17.2014	Campur	DESA	64451
4814	386	35.18.17.2015	Gondangkulon	DESA	64451
4815	386	35.18.17.2016	Senggowar	DESA	64451
4816	386	35.18.17.2017	Losari	DESA	64451
4817	387	35.18.18.2001	Sugihwaras	DESA	64452
4818	387	35.18.18.2002	Ngluyu	DESA	64452
4819	387	35.18.18.2003	Tempuran	DESA	64452
4820	387	35.18.18.2004	Lengkong Lor	DESA	64452
4821	387	35.18.18.2005	Gampeng	DESA	64452
4822	387	35.18.18.2006	Bajang	DESA	64452
4823	388	35.18.19.2001	Banjardowo	DESA	64393
4824	388	35.18.19.2002	Lengkong	DESA	64393
4825	388	35.18.19.2003	Jegreg	DESA	64393
4826	388	35.18.19.2004	Kedungmlaten	DESA	64393
4827	388	35.18.19.2005	Prayungan	DESA	64393
4828	388	35.18.19.2006	Sumbersono	DESA	64393
4829	388	35.18.19.2007	Balongasem	DESA	64393
4830	388	35.18.19.2008	Sawahan	DESA	64393
4831	388	35.18.19.2009	Ngringin	DESA	64393
4832	388	35.18.19.2010	Jatipunggur	DESA	64393
4833	388	35.18.19.2011	Ketandan	DESA	64393
4834	388	35.18.19.2012	Sumberkepuh	DESA	64393
4835	388	35.18.19.2013	Ngepung	DESA	64393
4836	388	35.18.19.2014	Pinggir	DESA	64393
4837	388	35.18.19.2015	Bangle	DESA	64393
4838	388	35.18.19.2016	Sumbermiri	DESA	64393
4839	389	35.18.20.2001	Perning	DESA	64392
4840	389	35.18.20.2002	Ngasem	DESA	64392
4841	389	35.18.20.2003	Gondang Wetan	DESA	64392
4842	389	35.18.20.2004	Jatikalen	DESA	64392
4843	389	35.18.20.2005	Begendeng	DESA	64392
4844	389	35.18.20.2006	Lumpangkuwik	DESA	64392
4845	389	35.18.20.2007	Dawuhan	DESA	64392
4846	389	35.18.20.2008	Munung	DESA	64392
4847	389	35.18.20.2009	Pulowetan	DESA	64392
4848	389	35.18.20.2010	Pule	DESA	64392
4849	389	35.18.20.2011	Dlururejo	DESA	64392
4850	390	35.19.01.2001	Tambakmas	DESA	63173
4851	390	35.19.01.2002	Tanjungrejo	DESA	63173
4852	390	35.19.01.2003	Sukorejo	DESA	63173
4853	390	35.19.01.2004	Pucanganom	DESA	63173
4854	390	35.19.01.2005	Krandegan	DESA	63173
4855	390	35.19.01.2006	Singgahan	DESA	63173
4856	390	35.19.01.2007	Sidorejo	DESA	63173
4857	390	35.19.01.2008	Palur	DESA	63173
4858	390	35.19.01.2009	Mojorejo	DESA	63173
4859	390	35.19.01.2010	Rejosari	DESA	63173
4860	390	35.19.01.2011	Kebonsari	DESA	63173
4861	390	35.19.01.2012	Balerejo	DESA	63173
4862	390	35.19.01.2013	Kedondong	DESA	63173
4863	390	35.19.01.2014	Bacem	DESA	63173
4864	391	35.19.02.1002	Mlilir	KELURAHAN	63174
4865	391	35.19.02.1012	Bangunsari	KELURAHAN	63174
4866	391	35.19.02.2001	Lembah	DESA	63174
4867	391	35.19.02.2003	Kradinan	DESA	63174
4868	391	35.19.02.2004	Suluk	DESA	63174
4869	391	35.19.02.2005	Blimbing	DESA	63174
4870	391	35.19.02.2006	Bader	DESA	63174
4871	391	35.19.02.2007	Candimulyo	DESA	63174
4872	391	35.19.02.2008	Glonggong	DESA	63174
4873	391	35.19.02.2009	Dolopo	DESA	63174
4874	391	35.19.02.2010	Doho	DESA	63174
4875	391	35.19.02.2011	Ketawang	DESA	63174
4876	392	35.19.03.2001	Banaran	DESA	63171
4877	392	35.19.03.2002	Klorogan	DESA	63171
4878	392	35.19.03.2003	Slambur	DESA	63171
4879	392	35.19.03.2004	Geger	DESA	63171
4880	392	35.19.03.2005	Sareng	DESA	63171
4881	392	35.19.03.2006	Purworejo	DESA	63171
4882	392	35.19.03.2007	Sumberejo	DESA	63171
4883	392	35.19.03.2008	Jatisari	DESA	63171
4884	392	35.19.03.2009	Uteran	DESA	63171
4885	392	35.19.03.2010	Pagotan	DESA	63171
4886	392	35.19.03.2011	Sangen	DESA	63171
4887	392	35.19.03.2012	Jogodayuh	DESA	63171
4888	392	35.19.03.2013	Nglandung	DESA	63171
4889	392	35.19.03.2014	Sambirejo	DESA	63171
4890	392	35.19.03.2015	Putat	DESA	63171
4891	392	35.19.03.2016	Kranggan	DESA	63171
4892	392	35.19.03.2017	Kaibon	DESA	63171
4893	392	35.19.03.2018	Kertobanyon	DESA	63171
4894	392	35.19.03.2019	Kertosari	DESA	63171
4895	393	35.19.04.2001	Ketandan	DESA	63172
4896	393	35.19.04.2002	Tileng	DESA	63172
4897	393	35.19.04.2003	Mendak	DESA	63172
4898	393	35.19.04.2004	Segulung	DESA	63172
4899	393	35.19.04.2005	Ngranget	DESA	63172
4900	393	35.19.04.2006	Padas	DESA	63172
4901	393	35.19.04.2007	Dagangan	DESA	63172
4902	393	35.19.04.2008	Joho	DESA	63172
4903	393	35.19.04.2009	Kepet	DESA	63172
4904	393	35.19.04.2010	Sewulan	DESA	63172
4905	393	35.19.04.2011	Jetis	DESA	63172
4906	393	35.19.04.2012	Banjarejo	DESA	63172
4907	393	35.19.04.2013	Mruwak	DESA	63172
4908	393	35.19.04.2014	Prambon	DESA	63172
4909	393	35.19.04.2015	Banjarsari Wetan	DESA	63172
4910	393	35.19.04.2016	Banjarsari Kulon	DESA	63172
4911	393	35.19.04.2017	Sukosari	DESA	63172
4912	394	35.19.05.2001	Kare	DESA	63182
4916	394	35.19.05.2005	Kuwiran	DESA	63182
4917	394	35.19.05.2006	Randualas	DESA	63182
4918	394	35.19.05.2007	Cermo	DESA	63182
4919	394	35.19.05.2008	Morang	DESA	63182
4920	395	35.19.06.2001	Batok	DESA	63156
4921	395	35.19.06.2002	Durenan	DESA	63156
4922	395	35.19.06.2003	Winong	DESA	63156
4923	395	35.19.06.2004	Tawangrejo	DESA	63156
4924	395	35.19.06.2005	Gemarang	DESA	63156
4925	395	35.19.06.2006	Sebayi	DESA	63156
4926	395	35.19.06.2007	Nampu	DESA	63156
4927	396	35.19.07.1003	Munggut	KELURAHAN	63181
4928	396	35.19.07.1009	Wungu	KELURAHAN	63181
4929	396	35.19.07.2001	Sidorejo	DESA	63181
4930	396	35.19.07.2002	Mojopurno	DESA	63181
4931	396	35.19.07.2004	Karangrejo	DESA	63181
4932	396	35.19.07.2005	Brumbun	DESA	63181
4933	396	35.19.07.2006	Kresek	DESA	63181
4934	396	35.19.07.2007	Mojorayung	DESA	63181
4935	396	35.19.07.2008	Bantengan	DESA	63181
4936	396	35.19.07.2010	Pilangrejo	DESA	63181
4937	396	35.19.07.2011	Tempursari	DESA	63181
4938	396	35.19.07.2012	Nglanduk	DESA	63181
4939	396	35.19.07.2013	Nglambangan	DESA	63181
4940	396	35.19.07.2014	Sobrah	DESA	63181
4941	397	35.19.08.1001	Nglames	KELURAHAN	63151
4942	397	35.19.08.2002	Sendangrejo	DESA	63151
4943	397	35.19.08.2003	Dempelan	DESA	63151
4944	397	35.19.08.2004	Betek	DESA	63151
4945	397	35.19.08.2005	Sirapan	DESA	63151
4946	397	35.19.08.2006	Dimong	DESA	63151
4947	397	35.19.08.2007	Tulungrejo	DESA	63151
4948	397	35.19.08.2008	Tanjungrejo	DESA	63151
4949	397	35.19.08.2009	Sumberejo	DESA	63151
4950	397	35.19.08.2010	Banjarsari	DESA	63151
4951	397	35.19.08.2011	Tiron	DESA	63151
4952	397	35.19.08.2012	Gunungsari	DESA	63151
4953	397	35.19.08.2013	Bagi	DESA	63151
4954	398	35.19.09.2001	Bukur	DESA	63161
4955	398	35.19.09.2002	Sambirejo	DESA	63161
4956	398	35.19.09.2003	Metesih	DESA	63161
4957	398	35.19.09.2004	Jiwan	DESA	63161
4958	398	35.19.09.2005	Sukolilo	DESA	63161
4959	398	35.19.09.2006	Kincang Wetan	DESA	63161
4960	398	35.19.09.2007	Kwangsen	DESA	63161
4961	398	35.19.09.2008	Grobogan	DESA	63161
4962	398	35.19.09.2009	Wayut	DESA	63161
4963	398	35.19.09.2010	Klagenserut	DESA	63161
4964	398	35.19.09.2011	Teguhan	DESA	63161
4965	398	35.19.09.2012	Ngetrep	DESA	63161
4966	398	35.19.09.2013	Bedoho	DESA	63161
4967	398	35.19.09.2014	Bibrik	DESA	63161
4968	399	35.19.10.2001	Garon	DESA	63152
4969	399	35.19.10.2002	Balerejo	DESA	63152
4970	399	35.19.10.2003	Kebonagung	DESA	63152
4971	399	35.19.10.2004	Gading	DESA	63152
4972	399	35.19.10.2005	Sumberbening	DESA	63152
4973	399	35.19.10.2006	Bulakrejo	DESA	63152
4974	399	35.19.10.2007	Tapelan	DESA	63152
4975	399	35.19.10.2008	Babadan Lor	DESA	63152
4976	399	35.19.10.2009	Warurejo	DESA	63152
4977	399	35.19.10.2010	Jerukgulung	DESA	63152
4978	399	35.19.10.2011	Kedungjati	DESA	63152
4979	399	35.19.10.2012	Glonggong	DESA	63152
4980	399	35.19.10.2013	Sogo	DESA	63152
4981	399	35.19.10.2014	Banaran	DESA	63152
4982	399	35.19.10.2015	Pacinan	DESA	63152
4983	399	35.19.10.2016	Kedungrejo	DESA	63152
4984	399	35.19.10.2017	Kuwu	DESA	63152
4985	399	35.19.10.2018	Simo	DESA	63152
4986	400	35.19.11.1012	Bangunsari	KELURAHAN	63153
4987	400	35.19.11.1013	Krajan	KELURAHAN	63153
4988	400	35.19.11.1014	Pandean	KELURAHAN	63153
4989	400	35.19.11.2001	Kaliabu	DESA	63153
4990	400	35.19.11.2002	Klecorejo	DESA	63153
4991	400	35.19.11.2003	Blabakan	DESA	63153
4992	400	35.19.11.2004	Wonorejo	DESA	63153
4993	400	35.19.11.2005	Kebonagung	DESA	63153
4994	400	35.19.11.2006	Darmorejo	DESA	63153
4995	400	35.19.11.2007	Kaligunting	DESA	63153
4996	400	35.19.11.2008	Sidodadi	DESA	63112
4997	400	35.19.11.2009	Kuncen	DESA	63153
4998	400	35.19.11.2010	Mejayan	DESA	63153
4999	400	35.19.11.2011	Ngampel	DESA	63153
5000	401	35.19.12.2001	Bandungan	DESA	63155
5001	401	35.19.12.2002	Pajaran	DESA	63155
5002	401	35.19.12.2003	Sugihwaras	DESA	63155
5003	401	35.19.12.2004	Sidorejo	DESA	63155
5004	401	35.19.12.2005	Bongsopotro	DESA	63155
5005	401	35.19.12.2006	Sukorejo	DESA	63155
5006	401	35.19.12.2007	Ngepeh	DESA	63155
5007	401	35.19.12.2008	Bajulan	DESA	63155
5008	401	35.19.12.2009	Bener	DESA	63155
5009	401	35.19.12.2010	Sumbersari	DESA	63155
5010	401	35.19.12.2011	Klumutan	DESA	63155
5011	401	35.19.12.2012	Sambirejo	DESA	63155
5012	401	35.19.12.2013	Tulung	DESA	63155
5013	401	35.19.12.2014	Sumberbendo	DESA	63155
5014	401	35.19.12.2015	Klangon	DESA	63155
5015	402	35.19.13.2001	Muneng	DESA	63154
5016	402	35.19.13.2002	Pulerejo	DESA	63154
5017	402	35.19.13.2003	Purworejo	DESA	63154
5018	402	35.19.13.2004	Kedungrejo	DESA	63154
5019	402	35.19.13.2005	Wonoayu	DESA	63154
5020	402	35.19.13.2006	Pilangkenceng	DESA	63154
5021	402	35.19.13.2007	Sumbergandu	DESA	63154
5022	402	35.19.13.2008	Kedungmaron	DESA	63154
5023	402	35.19.13.2009	Duren	DESA	63154
5024	402	35.19.13.2010	Dawuhan	DESA	63154
5025	402	35.19.13.2011	Bulu	DESA	63154
5026	402	35.19.13.2012	Kenongorejo	DESA	63154
5027	402	35.19.13.2013	Ngengor	DESA	63154
5028	402	35.19.13.2014	Gandul	DESA	63154
5029	402	35.19.13.2015	Luworo	DESA	63154
5030	402	35.19.13.2016	Kedungbanteng	DESA	63154
5031	402	35.19.13.2017	Krebet	DESA	63154
5032	402	35.19.13.2018	Ngale	DESA	63154
5033	403	35.19.14.2001	Sidomulyo	DESA	63162
5034	403	35.19.14.2002	Kanung	DESA	63162
5035	403	35.19.14.2003	Rejosari	DESA	63162
5036	403	35.19.14.2004	Pucangrejo	DESA	63162
5037	403	35.19.14.2005	Krokeh	DESA	63162
5038	403	35.19.14.2006	Lebakayu	DESA	63162
5039	403	35.19.14.2007	Bakur	DESA	63162
5040	403	35.19.14.2008	Golan	DESA	63162
5041	403	35.19.14.2009	Cabean	DESA	63162
5042	403	35.19.14.2010	Sawahan	DESA	63162
5043	403	35.19.14.2011	Pule	DESA	63162
5044	403	35.19.14.2012	Kajang	DESA	63162
5045	403	35.19.14.2013	Klumpit	DESA	63162
5046	404	35.19.15.2001	Ngadirejo	DESA	63157
5047	404	35.19.15.2002	Jatirejo	DESA	63157
5048	404	35.19.15.2003	Banyukambang	DESA	63157
5049	404	35.19.15.2004	Sidomulyo	DESA	63157
5050	404	35.19.15.2005	Wonoasri	DESA	63157
5051	404	35.19.15.2006	Plumpungrejo	DESA	63157
5052	404	35.19.15.2007	Bancong	DESA	63157
5053	404	35.19.15.2008	Purwosari	DESA	63157
5054	404	35.19.15.2009	Klitik	DESA	63157
5055	404	35.19.15.2010	Buduran	DESA	63157
5056	405	35.20.01.1005	Alastuwo	KELURAHAN	63362
5057	405	35.20.01.2001	Poncol	DESA	63362
5058	405	35.20.01.2002	Gonggang	DESA	63362
5059	405	35.20.01.2003	Janggan	DESA	63362
5060	405	35.20.01.2004	Genilangit	DESA	63362
5061	405	35.20.01.2006	Plangkrongan	DESA	63362
5062	405	35.20.01.2007	Cileng	DESA	63362
5063	405	35.20.01.2008	Sombo	DESA	63362
5064	406	35.20.02.1008	Parang	KELURAHAN	63371
5065	406	35.20.02.2001	Sayutan	DESA	63371
5066	406	35.20.02.2002	Nglopang	DESA	63371
5067	406	35.20.02.2003	Mategal	DESA	63371
5068	406	35.20.02.2004	Bungkuk	DESA	63371
5069	406	35.20.02.2005	Trosono	DESA	63371
5070	406	35.20.02.2006	Ngunut	DESA	63371
5071	406	35.20.02.2007	Ngaglik	DESA	63371
5072	406	35.20.02.2009	Tamanarum	DESA	63371
5073	406	35.20.02.2010	Pragak	DESA	63371
5074	406	35.20.02.2011	Sundul	DESA	63371
5075	406	35.20.02.2012	Joketro	DESA	63371
5076	406	35.20.02.2013	Krajan	DESA	63371
5077	407	35.20.03.1002	Lembeyan Kulon	KELURAHAN	63372
5078	407	35.20.03.2001	Kediren	DESA	63372
5079	407	35.20.03.2003	Lembeyan Wetan	DESA	63372
5080	407	35.20.03.2004	Tunggur	DESA	63372
5081	407	35.20.03.2005	Dukuh	DESA	63372
5082	407	35.20.03.2006	Kedungpanji	DESA	63372
5083	407	35.20.03.2007	Nguri	DESA	63372
5084	407	35.20.03.2008	Pupus	DESA	63372
5085	407	35.20.03.2009	Tapen	DESA	63372
5086	407	35.20.03.2010	Krowe	DESA	63372
5087	408	35.20.04.1013	Takeran	KELURAHAN	63381
5088	408	35.20.04.2009	Kiringan	DESA	63381
5089	408	35.20.04.2010	Duyung	DESA	63381
5090	408	35.20.04.2011	Tawangrejo	DESA	63381
5091	408	35.20.04.2012	Sawojajar	DESA	63381
5092	408	35.20.04.2014	Kuwonharjo	DESA	63381
5093	408	35.20.04.2015	Kepuhrejo	DESA	63381
5094	408	35.20.04.2016	Kerik	DESA	63381
5095	408	35.20.04.2017	Waduk	DESA	63381
5096	408	35.20.04.2018	Jomblang	DESA	63381
5097	408	35.20.04.2019	Kerang	DESA	63381
5098	408	35.20.04.2020	Madigondo	DESA	63381
5099	409	35.20.05.1010	Kawedanan	KELURAHAN	63382
5100	409	35.20.05.1011	Rejosari	KELURAHAN	63382
5101	409	35.20.05.1012	Sampung	KELURAHAN	63382
5102	409	35.20.05.2001	Mangunrejo	DESA	63382
5103	409	35.20.05.2002	Giripurno	DESA	63382
5104	409	35.20.05.2003	Ngentep	DESA	63382
5105	409	35.20.05.2004	Balerejo	DESA	63382
5106	409	35.20.05.2005	Garon	DESA	63382
5107	409	35.20.05.2006	Tladan	DESA	63382
5108	409	35.20.05.2007	Pojok	DESA	63382
5109	409	35.20.05.2008	Ngunut	DESA	63382
5110	409	35.20.05.2009	Tulung	DESA	63382
5111	409	35.20.05.2013	Bogem	DESA	63382
5112	409	35.20.05.2014	Jambangan	DESA	63382
5113	409	35.20.05.2015	Selorejo	DESA	63382
5114	409	35.20.05.2016	Sugihrejo	DESA	63382
5115	409	35.20.05.2017	Ngadirejo	DESA	63382
5116	409	35.20.05.2018	Karangrejo	DESA	63382
5117	409	35.20.05.2019	Genengan	DESA	63382
5118	409	35.20.05.2020	Mojorejo	DESA	63382
5119	410	35.20.06.1002	Mangkujayan	KELURAHAN	63316
5120	410	35.20.06.1003	Bulukerto	KELURAHAN	63315
5121	410	35.20.06.1004	Magetan	KELURAHAN	63319
5122	410	35.20.06.1010	Selosari	KELURAHAN	63313
5123	410	35.20.06.1011	Tawanganom	KELURAHAN	63312
5124	410	35.20.06.1012	Kepolorejo	KELURAHAN	63311
5125	410	35.20.06.1013	Sukowinangun	KELURAHAN	63319
5126	410	35.20.06.1014	Kebonagung	KELURAHAN	63317
5127	410	35.20.06.1015	Tambran	KELURAHAN	63318
5128	410	35.20.06.2001	Tambakrejo	DESA	63319
5129	410	35.20.06.2005	Ringinagung	DESA	63319
5130	410	35.20.06.2009	Candirejo	DESA	63319
5131	410	35.20.06.2016	Baron	DESA	63319
5132	410	35.20.06.2017	Purwosari	DESA	63319
5133	411	35.20.07.1011	Plaosan	KELURAHAN	63361
5134	411	35.20.07.1013	Sarangan	KELURAHAN	63361
5135	411	35.20.07.2001	Ngancar	DESA	63361
5136	411	35.20.07.2002	Plumpung	DESA	63361
5137	411	35.20.07.2003	Puntukdoro	DESA	63361
5138	411	35.20.07.2004	Bulugunung	DESA	63361
5139	411	35.20.07.2005	Bogoarum	DESA	63361
5140	411	35.20.07.2006	Randugede	DESA	63361
5141	411	35.20.07.2007	Sumberagung	DESA	63361
5142	411	35.20.07.2008	Nitikan	DESA	63361
5143	411	35.20.07.2009	Sidomukti	DESA	63361
5144	411	35.20.07.2010	Buluharjo	DESA	63361
5145	411	35.20.07.2012	Dadi	DESA	63361
5146	411	35.20.07.2014	Pacalan	DESA	63361
5147	411	35.20.07.2015	Sendangagung	DESA	63361
5148	412	35.20.08.1009	Panekan	KELURAHAN	63352
5149	412	35.20.08.2004	Terung	DESA	63352
5150	412	35.20.08.2005	Cepoko	DESA	63352
5151	412	35.20.08.2006	Milangasri	DESA	63352
5152	412	35.20.08.2007	Wates	DESA	63352
5153	412	35.20.08.2008	Sidowayah	DESA	63352
5154	412	35.20.08.2010	Tanjungsari	DESA	63352
5155	412	35.20.08.2011	Sumberdodol	DESA	63352
5156	412	35.20.08.2012	Manjung	DESA	63352
5157	412	35.20.08.2013	Tapak	DESA	63352
5158	412	35.20.08.2014	Sukowidi	DESA	63352
5159	412	35.20.08.2015	Bedagung	DESA	63352
5160	412	35.20.08.2016	Ngiliran	DESA	63352
5161	412	35.20.08.2017	Jabung	DESA	63352
5162	412	35.20.08.2018	Rejomulyo	DESA	63352
5163	412	35.20.08.2019	Turi	DESA	63352
5164	412	35.20.08.2020	Banjarejo	DESA	63352
5165	413	35.20.09.1009	Tinap	KELURAHAN	63391
5166	413	35.20.09.2001	Kalangketi	DESA	63391
5167	413	35.20.09.2002	Tamanan	DESA	63391
5168	413	35.20.09.2003	Tambakmas	DESA	63391
5169	413	35.20.09.2004	Bandar	DESA	63391
5170	413	35.20.09.2005	Bibis	DESA	63391
5171	413	35.20.09.2006	Sukomoro	DESA	63391
5172	413	35.20.09.2007	Bulu	DESA	63391
5173	413	35.20.09.2008	Pojoksari	DESA	63391
5174	413	35.20.09.2010	Kedungguwo	DESA	63391
5175	413	35.20.09.2011	Kembangan	DESA	63391
5176	413	35.20.09.2012	Kentangan	DESA	63391
5177	413	35.20.09.2013	Bogem	DESA	63391
5178	413	35.20.09.2014	Truneng	DESA	63391
5179	414	35.20.10.1012	Bendo	KELURAHAN	63384
5180	414	35.20.10.2001	Dukuh	DESA	63384
5181	414	35.20.10.2002	Belotan	DESA	63384
5182	414	35.20.10.2003	Pingkuk	DESA	63384
5183	414	35.20.10.2004	Tanjung	DESA	63384
5184	414	35.20.10.2005	Tegalarum	DESA	63384
5185	414	35.20.10.2006	Bulak	DESA	63384
5186	414	35.20.10.2007	Kinandang	DESA	63384
5187	414	35.20.10.2008	Soco	DESA	63384
5188	414	35.20.10.2009	Lemahbang	DESA	63384
5189	414	35.20.10.2010	Kledokan	DESA	63384
5190	414	35.20.10.2011	Carikan	DESA	63384
5191	414	35.20.10.2013	Bulugledeg	DESA	63384
5192	414	35.20.10.2014	Duwet	DESA	63384
5193	414	35.20.10.2015	Setren	DESA	63384
5194	414	35.20.10.2016	Kleco	DESA	63384
5195	415	35.20.11.1005	Maospati	KELURAHAN	63392
5196	415	35.20.11.1013	Kraton	KELURAHAN	63392
5197	415	35.20.11.1014	Mranggen	KELURAHAN	63392
5198	415	35.20.11.2001	Sugihwaras	DESA	63392
5199	415	35.20.11.2002	Tanjungsepreh	DESA	63392
5200	415	35.20.11.2003	Gulun	DESA	63392
5201	415	35.20.11.2004	Malang	DESA	63392
5202	415	35.20.11.2006	Klagen Gambiran	DESA	63392
5203	415	35.20.11.2007	Pandeyan	DESA	63392
5204	415	35.20.11.2008	Suratmajan	DESA	63392
5205	415	35.20.11.2009	Ronowijayan	DESA	63392
5206	415	35.20.11.2010	Ngujung	DESA	63392
5207	415	35.20.11.2011	Sumberejo	DESA	63392
5208	415	35.20.11.2012	Pesu	DESA	63392
5209	415	35.20.11.2015	Sempol	DESA	63392
5210	416	35.20.12.1005	Mangge	KELURAHAN	63395
5211	416	35.20.12.1006	Tebon	KELURAHAN	63395
5212	416	35.20.12.2001	Bogorejo	DESA	63395
5213	416	35.20.12.2002	Banjarejo	DESA	63137
5214	416	35.20.12.2003	Karangsono	DESA	63395
5215	416	35.20.12.2004	Purwodadi	DESA	63395
5216	416	35.20.12.2007	Manjung	DESA	63395
5217	416	35.20.12.2008	Ngumpul	DESA	63395
5218	416	35.20.12.2009	Panggung	DESA	63395
5219	416	35.20.12.2010	Blaran	DESA	63395
5220	416	35.20.12.2011	Jonggrang	DESA	63395
5221	416	35.20.12.2012	Rejomulyo	DESA	63395
5222	416	35.20.12.2013	Bangunasri	DESA	63395
5223	416	35.20.12.2014	Klagen	DESA	63395
5224	417	35.20.13.1001	Karangrejo	KELURAHAN	63395
5225	417	35.20.13.1006	Manisrejo	KELURAHAN	63395
5226	417	35.20.13.2002	Mantren	DESA	63395
5227	417	35.20.13.2003	Gondang	DESA	63395
5228	417	35.20.13.2004	Sambirembe	DESA	63395
5229	417	35.20.13.2005	Patihan	DESA	63395
5230	417	35.20.13.2007	Pelem	DESA	63395
5231	417	35.20.13.2008	Baluk	DESA	63395
5232	417	35.20.13.2009	Gebyog	DESA	63395
5233	417	35.20.13.2010	Maron	DESA	63395
5234	417	35.20.13.2011	Prampelan	DESA	63395
5235	417	35.20.13.2012	Grabahan	DESA	63395
5236	417	35.20.13.2013	Kauman	DESA	63395
5237	418	35.20.14.2001	Karas	DESA	63393
5238	418	35.20.14.2002	Sobontoro	DESA	63393
5239	418	35.20.14.2003	Sumursongo	DESA	63393
5240	418	35.20.14.2004	Taji	DESA	63393
5241	418	35.20.14.2005	Kuwon	DESA	63393
5242	418	35.20.14.2006	Jungke	DESA	63393
5243	418	35.20.14.2007	Temboro	DESA	63393
5244	418	35.20.14.2008	Temenggungan	DESA	63393
5245	418	35.20.14.2009	Geplak	DESA	63393
5246	418	35.20.14.2010	Botok	DESA	63393
5247	418	35.20.14.2011	Ginuk	DESA	63393
5248	419	35.20.15.2001	Kartoharjo	DESA	63394
5249	419	35.20.15.2002	Mrahu	DESA	63394
5250	419	35.20.15.2003	Klurahan	DESA	63394
5251	419	35.20.15.2004	Pencol	DESA	63394
5252	419	35.20.15.2005	Sukowidi	DESA	63394
5253	419	35.20.15.2006	Ngelang	DESA	63394
5254	419	35.20.15.2007	Jajar	DESA	63394
5255	419	35.20.15.2008	Gunungan	DESA	63394
5256	419	35.20.15.2009	Jeruk	DESA	63394
5257	419	35.20.15.2010	Bayemwetan	DESA	63394
5258	419	35.20.15.2011	Bayemtaman	DESA	63394
5259	419	35.20.15.2012	Karangmojo	DESA	63394
5260	420	35.20.16.2001	Selotinatah	DESA	63351
5261	420	35.20.16.2002	Pendem	DESA	63351
5262	420	35.20.16.2003	Bangsri	DESA	63351
5263	420	35.20.16.2004	Selopanggung	DESA	63351
5264	420	35.20.16.2005	Sumberdukun	DESA	63351
5265	420	35.20.16.2006	Baleasri	DESA	63351
5266	420	35.20.16.2007	Balegondo	DESA	63351
5267	420	35.20.16.2008	Ngariboyo	DESA	63351
5268	420	35.20.16.2009	Mojopurno	DESA	63361
5269	420	35.20.16.2010	Banyudono	DESA	63351
5270	420	35.20.16.2011	Banjarpanjang	DESA	63351
5271	420	35.20.16.2012	Banjarejo	DESA	63351
5272	421	35.20.17.2001	Sukowidi	DESA	63383
5273	421	35.20.17.2002	Semen	DESA	63383
5274	421	35.20.17.2003	Goranggareng	DESA	63383
5275	421	35.20.17.2004	Petungrejo	DESA	63383
5276	421	35.20.17.2005	Nguntoronadi	DESA	63383
5277	421	35.20.17.2006	Simbatan	DESA	63383
5278	421	35.20.17.2007	Purworejo	DESA	63383
5279	421	35.20.17.2008	Kenongomulyo	DESA	63383
5280	421	35.20.17.2009	Driyorejo	DESA	63383
5281	422	35.20.18.2001	Sambirobyong	DESA	63319
5282	422	35.20.18.2002	Campursari	DESA	63319
5283	422	35.20.18.2003	Kalang	DESA	63319
5284	422	35.20.18.2004	Durenan	DESA	63361
5285	422	35.20.18.2005	Sidorejo	DESA	63361
5286	422	35.20.18.2006	Getasanyar	DESA	63361
5287	422	35.20.18.2007	Sidomulyo	DESA	63361
5288	422	35.20.18.2008	Sumbersawit	DESA	63352
5289	422	35.20.18.2009	Sidokerto	DESA	63352
5290	422	35.20.18.2010	Widorokandang	DESA	63352
5291	423	35.21.01.2001	Wonosari	DESA	63264
5292	423	35.21.01.2002	Pandansari	DESA	63264
5293	423	35.21.01.2003	Girikerto	DESA	63264
5294	423	35.21.01.2004	Ngrendeng	DESA	63264
5295	423	35.21.01.2005	Hargosari	DESA	63264
5296	423	35.21.01.2006	Pocol	DESA	63264
5297	423	35.21.01.2007	Gendol	DESA	63264
5298	423	35.21.01.2008	Sine	DESA	63264
5299	423	35.21.01.2009	Sumberejo	DESA	63264
5300	423	35.21.01.2010	Sumbersari	DESA	63264
5301	423	35.21.01.2011	Kuniran	DESA	63264
5302	423	35.21.01.2012	Tulakan	DESA	63264
5303	423	35.21.01.2013	Ketanggung	DESA	63264
5304	423	35.21.01.2014	Jagir	DESA	63264
5305	423	35.21.01.2015	Kauman	DESA	63264
5306	424	35.21.02.2001	Hargomulyo	DESA	63263
5307	424	35.21.02.2002	Giriharjo	DESA	63263
5308	424	35.21.02.2003	Setono	DESA	63263
5309	424	35.21.02.2004	Wakah	DESA	63263
5310	424	35.21.02.2005	Tawangrejo	DESA	63263
5311	424	35.21.02.2006	Sambirejo	DESA	63263
5312	424	35.21.02.2007	Manisharjo	DESA	63263
5313	424	35.21.02.2008	Sidomulyo	DESA	63263
5314	424	35.21.02.2009	Ngrambe	DESA	63263
5315	424	35.21.02.2010	Babadan	DESA	63263
5316	424	35.21.02.2011	Krandegan	DESA	63263
5317	424	35.21.02.2012	Pucangan	DESA	63263
5318	424	35.21.02.2013	Cepoko	DESA	63263
5319	424	35.21.02.2014	Mendiro	DESA	63263
5320	425	35.21.03.2001	Umbulrejo	DESA	63262
5321	425	35.21.03.2002	Kletekan	DESA	63262
5322	425	35.21.03.2003	Jaten	DESA	63262
5323	425	35.21.03.2004	Girimulyo	DESA	63262
5324	425	35.21.03.2005	Ngrayudan	DESA	63262
5325	425	35.21.03.2006	Talang	DESA	63262
5326	425	35.21.03.2007	Macanan	DESA	63262
5327	425	35.21.03.2008	Brubuh	DESA	63262
5328	425	35.21.03.2009	Jogorogo	DESA	63262
5329	425	35.21.03.2010	Dawung	DESA	63262
5330	425	35.21.03.2011	Tanjungsari	DESA	63262
5331	425	35.21.03.2012	Soco	DESA	63262
5332	426	35.21.04.2001	Karanggupito	DESA	63261
5333	426	35.21.04.2002	Karangrejo	DESA	63261
5334	426	35.21.04.2003	Simo	DESA	63261
5335	426	35.21.04.2004	Ploso	DESA	63261
5336	426	35.21.04.2005	Majasem	DESA	63261
5337	426	35.21.04.2006	Kendal	DESA	63261
5338	426	35.21.04.2007	Sidorejo	DESA	63261
5339	426	35.21.04.2008	Gayam	DESA	63261
5340	426	35.21.04.2009	Dadapan	DESA	63261
5341	426	35.21.04.2010	Patalan	DESA	63261
5342	427	35.21.05.2005	Keraswetan	DESA	63271
5343	427	35.21.05.2006	Keniten	DESA	63271
5344	427	35.21.05.2007	Tambakromo	DESA	63271
5345	427	35.21.05.2009	Tepas	DESA	63271
5346	427	35.21.05.2010	Geneng	DESA	63271
5347	427	35.21.05.2011	Sidorejo	DESA	63271
5348	427	35.21.05.2012	Baderan	DESA	63271
5349	427	35.21.05.2013	Kasreman	DESA	63271
5350	427	35.21.05.2014	Kersikan	DESA	63271
5351	427	35.21.05.2015	Dempel	DESA	63271
5352	427	35.21.05.2016	Klitik	DESA	63271
5353	427	35.21.05.2017	Kersoharjo	DESA	63271
5354	427	35.21.05.2018	Klampisan	DESA	63271
5355	428	35.21.06.2001	Kendung	DESA	63283
5356	428	35.21.06.2002	Dinden	DESA	63283
5357	428	35.21.06.2003	Pojok	DESA	63283
5358	428	35.21.06.2004	Jenangan	DESA	63283
5359	428	35.21.06.2005	Purwosari	DESA	63283
5360	428	35.21.06.2006	Tirak	DESA	63283
5361	428	35.21.06.2007	Sumengko	DESA	63283
5362	428	35.21.06.2008	Simo	DESA	63283
5363	428	35.21.06.2009	Warukkalong	DESA	63283
5364	428	35.21.06.2010	Kwadungan	DESA	63283
5365	428	35.21.06.2011	Budug	DESA	63283
5366	428	35.21.06.2012	Mojomanis	DESA	63283
5367	428	35.21.06.2013	Banget	DESA	63283
5368	428	35.21.06.2014	Karangsono	DESA	63283
5369	429	35.21.07.2001	Campurasri	DESA	63284
5370	429	35.21.07.2002	Danguk	DESA	63284
5371	429	35.21.07.2003	Gempol	DESA	63284
5372	429	35.21.07.2004	Ringinanom	DESA	63284
5373	429	35.21.07.2005	Sembung	DESA	63284
5374	429	35.21.07.2006	Sidorejo	DESA	63284
5375	429	35.21.07.2007	Dungmiri	DESA	63284
5376	429	35.21.07.2008	Brangol	DESA	63284
5377	429	35.21.07.2009	Sidokerto	DESA	63284
5378	429	35.21.07.2010	Jatipuro	DESA	63284
5379	429	35.21.07.2011	Puhti	DESA	63284
5380	429	35.21.07.2012	Sawo	DESA	63284
5381	429	35.21.07.2013	Karangjati	DESA	63284
5382	429	35.21.07.2014	Legundi	DESA	63284
5383	429	35.21.07.2015	Rejomulyo	DESA	63284
5384	429	35.21.07.2016	Rejuno	DESA	63284
5385	429	35.21.07.2017	Plosolor	DESA	63284
5386	430	35.21.08.2001	Banjaransari	DESA	63280
5387	430	35.21.08.2002	Bendo	DESA	63280
5388	430	35.21.08.2003	Tambakromo	DESA	63280
5389	430	35.21.08.2004	Tungkulrejo	DESA	63280
5390	430	35.21.08.2005	Bintoyo	DESA	63280
5391	430	35.21.08.2006	Sukowiyono	DESA	63280
5392	430	35.21.08.2007	Munggut	DESA	63280
5393	430	35.21.08.2011	Pacing	DESA	63280
5394	430	35.21.08.2012	Padas	DESA	63280
5395	430	35.21.08.2013	Kedungprahu	DESA	63280
5396	430	35.21.08.2014	Sambiroto	DESA	63280
5397	430	35.21.08.2015	Kwadungan Lor	DESA	63280
5398	431	35.21.09.1013	Margomulyo	KELURAHAN	63217
5399	431	35.21.09.1014	Karangtengah	KELURAHAN	63218
5400	431	35.21.09.1015	Ketanggi	KELURAHAN	63211
5401	431	35.21.09.1016	Pelem	KELURAHAN	63212
5402	431	35.21.09.2001	Mangunharjo	DESA	63218
5403	431	35.21.09.2002	Kandangan	DESA	63218
5404	431	35.21.09.2003	Kartoharjo	DESA	63218
5405	431	35.21.09.2004	Karangasri	DESA	63218
5406	431	35.21.09.2005	Banyuurip	DESA	63218
5407	431	35.21.09.2006	Beran	DESA	63216
5408	431	35.21.09.2007	Jururejo	DESA	63215
5409	431	35.21.09.2008	Grudo	DESA	63214
5410	431	35.21.09.2009	Watualang	DESA	63218
5411	431	35.21.09.2010	Ngawi	DESA	63218
5412	431	35.21.09.2011	Karangtengah Prandon	DESA	63218
5413	431	35.21.09.2012	Kerek	DESA	63218
5414	432	35.21.10.2001	Gentong	DESA	63253
5415	432	35.21.10.2002	Babadan	DESA	63253
5416	432	35.21.10.2003	Semen	DESA	63253
5417	432	35.21.10.2004	Kedungputri	DESA	63253
5418	432	35.21.10.2005	Tempuran	DESA	63253
5419	432	35.21.10.2006	Dawu	DESA	63253
5420	432	35.21.10.2007	Paron	DESA	63253
5421	432	35.21.10.2008	Jambangan	DESA	63253
5422	432	35.21.10.2009	Teguhan	DESA	63253
5423	432	35.21.10.2010	Sirigan	DESA	63253
5424	432	35.21.10.2011	Jeblogan	DESA	63253
5425	432	35.21.10.2012	Ngale	DESA	63253
5426	432	35.21.10.2013	Gelung	DESA	63253
5427	432	35.21.10.2014	Kebon	DESA	63253
5428	433	35.21.11.2001	Begal	DESA	63254
5429	433	35.21.11.2002	Wonorejo	DESA	63254
5430	433	35.21.11.2003	Katikan	DESA	63254
5431	433	35.21.11.2004	Pelang Kidul	DESA	63254
5432	433	35.21.11.2005	Kedunggalar	DESA	63254
5433	433	35.21.11.2006	Jatigembol	DESA	63254
5434	433	35.21.11.2007	Pelang Lor	DESA	63254
5435	433	35.21.11.2008	Bangunrejo Kidul	DESA	63254
5436	433	35.21.11.2009	Jenggrik	DESA	63254
5437	433	35.21.11.2010	Wonokerto	DESA	63254
5438	433	35.21.11.2011	Gemarang	DESA	63254
5439	433	35.21.11.2012	Kawu	DESA	63254
5440	434	35.21.12.2001	Banyubiru	DESA	63256
5441	434	35.21.12.2002	Kedunggudel	DESA	63256
5442	434	35.21.12.2003	Sekaralas	DESA	63256
5443	434	35.21.12.2004	Sekarputih	DESA	63256
5444	434	35.21.12.2005	Kayutrejo	DESA	63256
5445	434	35.21.12.2006	Sidolaju	DESA	63256
5446	434	35.21.12.2007	Karangbanyu	DESA	63256
5447	434	35.21.12.2008	Widodaren	DESA	63256
5448	434	35.21.12.2009	Gendingan	DESA	63256
5449	434	35.21.12.2010	Kauman	DESA	63256
5450	434	35.21.12.2011	Sidomakmur	DESA	63256
5451	434	35.21.12.2012	Walikukun	DESA	63256
5452	435	35.21.13.2001	Sambirejo	DESA	63260
5453	435	35.21.13.2002	Mantingan	DESA	63260
5454	435	35.21.13.2003	Kedungharjo	DESA	63260
5455	435	35.21.13.2004	Pakah	DESA	63260
5456	435	35.21.13.2005	Tambakboyo	DESA	63260
5457	435	35.21.13.2006	Pengkol	DESA	63260
5458	435	35.21.13.2007	Jatimulyo	DESA	63260
5459	436	35.21.14.2001	Babadan	DESA	63282
5460	436	35.21.14.2002	Pohkonyal	DESA	63282
5461	436	35.21.14.2003	Sumber	DESA	63282
5462	436	35.21.14.2004	Gandri	DESA	63282
5463	436	35.21.14.2005	Pleset	DESA	63282
5464	436	35.21.14.2006	Waruktengah	DESA	63282
5465	436	35.21.14.2007	Ngompro	DESA	63282
5466	436	35.21.14.2008	Pangkur	DESA	63282
5467	436	35.21.14.2009	Paras	DESA	63282
5468	437	35.21.15.2001	Sumberbening	DESA	63285
5469	437	35.21.15.2002	Mojo	DESA	63285
5470	437	35.21.15.2003	Krompol	DESA	63285
5471	437	35.21.15.2004	Bringin	DESA	63285
5472	437	35.21.15.2005	Dero	DESA	63285
5473	437	35.21.15.2006	Lego Wetan	DESA	63285
5474	437	35.21.15.2007	Gandong	DESA	63285
5475	437	35.21.15.2008	Dampit	DESA	63285
5476	437	35.21.15.2009	Suruh	DESA	63285
5477	437	35.21.15.2010	Kenongorejo	DESA	63285
5478	438	35.21.16.2001	Kalang	DESA	63252
5479	438	35.21.16.2002	Pitu	DESA	63252
5480	438	35.21.16.2003	Dumplengan	DESA	63252
5481	438	35.21.16.2004	Selopuro	DESA	63252
5482	438	35.21.16.2005	Karanggeneng	DESA	63252
5483	438	35.21.16.2006	Ngancar	DESA	63252
5484	438	35.21.16.2007	Cantel	DESA	63252
5485	438	35.21.16.2008	Papungan	DESA	63252
5486	438	35.21.16.2009	Banjarbanggi	DESA	63252
5487	438	35.21.16.2010	Bangunrejo Lor	DESA	63252
5488	439	35.21.17.2001	Karanganyar	DESA	63257
5489	439	35.21.17.2002	Mengger	DESA	63257
5490	439	35.21.17.2003	Gembol	DESA	63257
5491	439	35.21.17.2004	Sriwedari	DESA	63257
5492	439	35.21.17.2005	Bangunrejo	DESA	63257
5493	439	35.21.17.2006	Pandean	DESA	63257
5494	439	35.21.17.2007	Sekarjati	DESA	63257
5495	440	35.21.18.2001	Randusongo	DESA	63270
5496	440	35.21.18.2002	Widodaren	DESA	63270
5497	440	35.21.18.2003	Gerih	DESA	63270
5498	440	35.21.18.2004	Keraskulon	DESA	63270
5499	440	35.21.18.2005	Guyung	DESA	63270
5500	441	35.21.19.2001	Jatirejo	DESA	63281
5501	441	35.21.19.2002	Cangakan	DESA	63281
5502	441	35.21.19.2003	Karangmalang	DESA	63281
5503	441	35.21.19.2004	Gunungsari	DESA	63281
5504	441	35.21.19.2005	Kasreman	DESA	63281
5505	441	35.21.19.2006	Legokulon	DESA	63281
5506	441	35.21.19.2007	Tawun	DESA	63281
5507	441	35.21.19.2008	Kiyonten	DESA	63281
5508	442	35.22.01.2001	Luwihaji	DESA	62165
5509	442	35.22.01.2002	Sugihwaras	DESA	62165
5510	442	35.22.01.2003	Nganti	DESA	62165
5511	442	35.22.01.2004	Jumok	DESA	62165
5512	442	35.22.01.2005	Sumberagung	DESA	62165
5513	442	35.22.01.2006	Mojorejo	DESA	62165
5514	442	35.22.01.2007	Ngraho	DESA	62165
5515	442	35.22.01.2008	Blimbinggede	DESA	62165
5516	442	35.22.01.2009	Kalirejo	DESA	62165
5517	442	35.22.01.2010	Tapelan	DESA	62165
5518	442	35.22.01.2011	Tanggungan	DESA	62165
5519	442	35.22.01.2012	Pandan	DESA	62165
5520	442	35.22.01.2013	Sumberarum	DESA	62165
5521	442	35.22.01.2014	Payaman	DESA	62165
5522	442	35.22.01.2015	Bancer	DESA	62165
5523	442	35.22.01.2016	Klempun	DESA	62165
5524	443	35.22.02.2001	Napis	DESA	62166
5525	443	35.22.02.2002	Jatimulyo	DESA	62166
5526	443	35.22.02.2003	Ngrancang	DESA	62166
5527	443	35.22.02.2004	Turi	DESA	62166
5528	443	35.22.02.2005	Malingmati	DESA	62166
5529	443	35.22.02.2006	Tambakrejo	DESA	62166
5530	443	35.22.02.2007	Bakalan	DESA	62166
5531	443	35.22.02.2008	Jawik	DESA	62166
5532	443	35.22.02.2009	Sukorejo	DESA	62166
5533	443	35.22.02.2010	Gading	DESA	62166
5534	443	35.22.02.2011	Pengkol	DESA	62166
5535	443	35.22.02.2012	Tanjung	DESA	62166
5536	443	35.22.02.2013	Gamongan	DESA	62166
5537	443	35.22.02.2014	Kalisumber	DESA	62166
5538	443	35.22.02.2015	Mulyorejo	DESA	62166
5539	443	35.22.02.2016	Dolokgede	DESA	62166
5540	443	35.22.02.2017	Sendangrejo	DESA	62166
5541	443	35.22.02.2018	Kacangan	DESA	62166
5542	444	35.22.03.2001	Nglampin	DESA	62167
5543	444	35.22.03.2002	Karangmangu	DESA	62167
5544	444	35.22.03.2003	Ngambon	DESA	62167
5545	444	35.22.03.2004	Sengon	DESA	62167
5546	444	35.22.03.2005	Bondol	DESA	62167
5547	445	35.22.04.2001	Butoh	DESA	62154
5548	445	35.22.04.2002	Trenggulunan	DESA	62154
5549	445	35.22.04.2003	Setren	DESA	62154
5550	445	35.22.04.2004	Mediyunan	DESA	62154
5551	445	35.22.04.2005	Kolong	DESA	62154
5552	445	35.22.04.2006	Sendangharjo	DESA	62154
5553	445	35.22.04.2007	Ngadiluwih	DESA	62154
5554	445	35.22.04.2008	Ngasem	DESA	62154
5555	445	35.22.04.2009	Bandungrejo	DESA	62154
5556	445	35.22.04.2010	Tengger	DESA	62154
5557	445	35.22.04.2011	Ngantru	DESA	62154
5558	445	35.22.04.2012	Sambong	DESA	62154
5559	445	35.22.04.2013	Dukohkidul	DESA	62154
5560	445	35.22.04.2014	Wadang	DESA	62154
5561	445	35.22.04.2015	Jampet	DESA	62154
5562	445	35.22.04.2016	Bareng	DESA	62154
5563	445	35.22.04.2017	Jelu	DESA	62154
5564	446	35.22.05.2001	Bubulan	DESA	62172
5565	446	35.22.05.2002	Cancung	DESA	62172
5566	446	35.22.05.2003	Clebung	DESA	62172
5567	446	35.22.05.2004	Sumberbendo	DESA	62172
5568	446	35.22.05.2005	Ngorogunung	DESA	62172
5569	447	35.22.06.2001	Ngunut	DESA	62171
5570	447	35.22.06.2002	Dander	DESA	62171
5571	447	35.22.06.2003	Growok	DESA	62171
5572	447	35.22.06.2004	Sumberarum	DESA	62171
5573	447	35.22.06.2005	Kunci	DESA	62171
5574	447	35.22.06.2006	Jatiblimbing	DESA	62171
5575	447	35.22.06.2007	Ngraseh	DESA	62171
5576	447	35.22.06.2008	Mojoranu	DESA	62171
5577	447	35.22.06.2009	Sendangrejo	DESA	62171
5578	447	35.22.06.2010	Karangsono	DESA	62171
5579	447	35.22.06.2011	Sumberagung	DESA	62171
5580	447	35.22.06.2012	Sumodikaran	DESA	62171
5581	447	35.22.06.2013	Ngumpakdalem	DESA	62171
5582	447	35.22.06.2014	Sumbertlaseh	DESA	62171
5583	447	35.22.06.2015	Ngulanan	DESA	62171
5584	447	35.22.06.2016	Ngablak	DESA	62171
5585	448	35.22.07.2001	Bareng	DESA	62183
5586	448	35.22.07.2002	Drenges	DESA	62183
5587	448	35.22.07.2003	Wedoro	DESA	62183
5588	448	35.22.07.2004	Panunggalan	DESA	62183
5589	448	35.22.07.2005	Alasgung	DESA	62183
5590	448	35.22.07.2006	Siwalan	DESA	62183
5591	448	35.22.07.2007	Glagahan	DESA	62183
5592	448	35.22.07.2008	Panemon	DESA	62183
5593	448	35.22.07.2009	Jatitengah	DESA	62183
5594	448	35.22.07.2010	Sugihwaras	DESA	62183
5595	448	35.22.07.2011	Trate	DESA	62183
5596	448	35.22.07.2012	Bulu	DESA	62183
5597	448	35.22.07.2013	Nglajang	DESA	62183
5598	448	35.22.07.2014	Kedungdowo	DESA	62183
5599	448	35.22.07.2015	Glagahwangi	DESA	62183
5600	448	35.22.07.2016	Balongrejo	DESA	62183
5601	448	35.22.07.2017	Genjor	DESA	62183
5602	449	35.22.08.2001	Babad	DESA	62195
5603	449	35.22.08.2002	Pejok	DESA	62195
5604	449	35.22.08.2003	Dayukidul	DESA	62195
5605	449	35.22.08.2004	Panjang	DESA	62195
5606	449	35.22.08.2005	Tondomulo	DESA	62195
5607	449	35.22.08.2006	Kesongo	DESA	62195
5608	449	35.22.08.2007	Kendung	DESA	62195
5609	449	35.22.08.2008	Mlideg	DESA	62195
5610	449	35.22.08.2009	Tumbrasanom	DESA	62195
5611	449	35.22.08.2010	Kedungadem	DESA	62195
5612	449	35.22.08.2011	Duwel	DESA	62195
5613	449	35.22.08.2012	Kepohkidul	DESA	62195
5614	449	35.22.08.2013	Geger	DESA	62195
5615	449	35.22.08.2014	Kedungrejo	DESA	62195
5616	449	35.22.08.2015	Megale	DESA	62195
5617	449	35.22.08.2016	Sidorejo	DESA	62195
5618	449	35.22.08.2017	Drokilo	DESA	62195
5619	449	35.22.08.2018	Mojorejo	DESA	62195
5620	449	35.22.08.2019	Jamberejo	DESA	62195
5621	449	35.22.08.2020	Sidomulyo	DESA	62195
5622	449	35.22.08.2021	Tlogoagung	DESA	62195
5623	449	35.22.08.2022	Ngrandu	DESA	62195
5624	449	35.22.08.2023	Balongcabe	DESA	62195
5625	450	35.22.09.2001	Pejok	DESA	62194
5626	450	35.22.09.2002	Cengkir	DESA	62194
5627	450	35.22.09.2003	Kepoh	DESA	62194
5628	450	35.22.09.2004	Sidomukti	DESA	62194
5629	450	35.22.09.2005	Simorejo	DESA	62194
5630	450	35.22.09.2006	Krangkong	DESA	62194
5631	450	35.22.09.2007	Nglumber	DESA	62194
5632	450	35.22.09.2008	Brangkal	DESA	62194
5633	450	35.22.09.2009	Mojosari	DESA	62194
5634	450	35.22.09.2010	Balongdowo	DESA	62194
5635	450	35.22.09.2011	Sumberoto	DESA	62194
5636	450	35.22.09.2012	Pohwates	DESA	62194
5637	450	35.22.09.2013	Turigede	DESA	62194
5638	450	35.22.09.2014	Bayemgede	DESA	62194
5639	450	35.22.09.2015	Tlogorejo	DESA	62194
5640	450	35.22.09.2016	Sumberagung	DESA	62194
5641	450	35.22.09.2017	Woro	DESA	62194
5642	450	35.22.09.2018	Bumirejo	DESA	62194
5643	450	35.22.09.2019	Betet	DESA	62194
5644	450	35.22.09.2020	Jipo	DESA	62194
5645	450	35.22.09.2021	Ngranggonanyar	DESA	62194
5646	450	35.22.09.2022	Mudung	DESA	62194
5647	450	35.22.09.2023	Karangan	DESA	62194
5648	450	35.22.09.2024	Sugihwaras	DESA	62194
5649	450	35.22.09.2025	Sumbergede	DESA	62194
5650	451	35.22.10.2001	Drajat	DESA	62192
5651	451	35.22.10.2002	Banjaranyar	DESA	62192
5652	451	35.22.10.2003	Ngemplak	DESA	62192
5653	451	35.22.10.2004	Sraturejo	DESA	62192
5654	451	35.22.10.2005	Blongsong	DESA	62192
5655	451	35.22.10.2006	Baureno	DESA	62192
5656	451	35.22.10.2007	Trojalu	DESA	62192
5657	451	35.22.10.2008	Tulungagung	DESA	62192
5658	451	35.22.10.2009	Selorejo	DESA	62192
5659	451	35.22.10.2010	Tlogoagung	DESA	62192
5660	451	35.22.10.2011	Sumuragung	DESA	62192
5661	451	35.22.10.2012	Gajah	DESA	62192
5662	451	35.22.10.2013	Kalisari	DESA	62192
5663	451	35.22.10.2014	Tanggungan	DESA	62192
5664	451	35.22.10.2015	Gunungsari	DESA	62192
5665	451	35.22.10.2016	Bumiayu	DESA	62192
5666	451	35.22.10.2017	Kauman	DESA	62192
5667	451	35.22.10.2018	Karangdayu	DESA	62192
5668	451	35.22.10.2019	Pasinan	DESA	62192
5669	451	35.22.10.2020	Banjaran	DESA	62192
5670	451	35.22.10.2021	Sembunglor	DESA	62192
5671	451	35.22.10.2022	Pomahan	DESA	62192
5672	451	35.22.10.2023	Pucangarum	DESA	62192
5673	451	35.22.10.2024	Kadungrejo	DESA	62192
5674	451	35.22.10.2025	Lebaksari	DESA	62192
5675	452	35.22.11.2001	Semambung	DESA	62193
5676	452	35.22.11.2002	Kanor	DESA	62193
5677	452	35.22.11.2003	Tambahrejo	DESA	62193
5678	452	35.22.11.2004	Piyak	DESA	62193
5679	452	35.22.11.2005	Kabalan	DESA	62193
5680	452	35.22.11.2006	Cangaan	DESA	62193
5681	452	35.22.11.2007	Sarangan	DESA	62193
5682	452	35.22.11.2008	Tejo	DESA	62193
5683	452	35.22.11.2009	Simbatan	DESA	62193
5684	452	35.22.11.2010	Pesen	DESA	62193
5685	452	35.22.11.2011	Samberan	DESA	62193
5686	452	35.22.11.2012	Palembon	DESA	62193
5687	452	35.22.11.2013	Sedeng	DESA	62193
5688	452	35.22.11.2014	Caruban	DESA	62193
5689	452	35.22.11.2015	Sumberwangi	DESA	62193
5690	452	35.22.11.2016	Prigi	DESA	62193
5691	452	35.22.11.2017	Pilang	DESA	62193
5692	452	35.22.11.2018	Gedongarum	DESA	62193
5693	452	35.22.11.2019	Kedungprimpen	DESA	62193
5694	452	35.22.11.2020	Temu	DESA	62193
5695	452	35.22.11.2021	Simorejo	DESA	62193
5696	452	35.22.11.2022	Bungur	DESA	62193
5697	452	35.22.11.2023	Bakung	DESA	62193
5698	452	35.22.11.2024	Nglarangan	DESA	62193
5699	452	35.22.11.2025	Sroyo	DESA	62193
5700	453	35.22.12.2001	Tlogohaji	DESA	62191
5701	453	35.22.12.2002	Ngampal	DESA	62191
5702	453	35.22.12.2003	Kedungrejo	DESA	62191
5703	453	35.22.12.2004	Mlinjeng	DESA	62191
5704	453	35.22.12.2005	Banjarejo	DESA	62191
5705	453	35.22.12.2006	Sumberrejo	DESA	62191
5706	453	35.22.12.2007	Kayulemah	DESA	62191
5707	453	35.22.12.2008	Teleng	DESA	62191
5708	453	35.22.12.2009	Wotan	DESA	62191
5709	453	35.22.12.2010	Sambongrejo	DESA	62191
5710	453	35.22.12.2011	Sendangagung	DESA	62191
5711	453	35.22.12.2012	Deru	DESA	62191
5712	453	35.22.12.2013	Pekuwon	DESA	62191
5713	453	35.22.12.2014	Karangdowo	DESA	62191
5714	453	35.22.12.2015	Pejambon	DESA	62191
5715	453	35.22.12.2016	Tulungrejo	DESA	62191
5716	453	35.22.12.2017	Karangdinoyo	DESA	62191
5717	453	35.22.12.2018	Butoh	DESA	62191
5718	453	35.22.12.2019	Mejuwet	DESA	62191
5719	453	35.22.12.2020	Prayungan	DESA	62191
5720	453	35.22.12.2021	Sumuragung	DESA	62191
5721	453	35.22.12.2022	Jatigede	DESA	62191
5722	453	35.22.12.2023	Talun	DESA	62191
5723	453	35.22.12.2024	Bogangin	DESA	62191
5724	453	35.22.12.2025	Sumberharjo	DESA	62191
5725	453	35.22.12.2026	Margoagung	DESA	62191
5726	454	35.22.13.2001	Sidobandung	DESA	62182
5727	454	35.22.13.2002	Mayangkawis	DESA	62182
5728	454	35.22.13.2003	Kenep	DESA	62182
5729	454	35.22.13.2004	Pohbogo	DESA	62182
5730	454	35.22.13.2005	Penganten	DESA	62182
5731	454	35.22.13.2006	Bulaklo	DESA	62182
5732	454	35.22.13.2007	Bulu	DESA	62182
5733	454	35.22.13.2008	Kemamang	DESA	62182
5734	454	35.22.13.2009	Ngadiluhur	DESA	62182
5735	454	35.22.13.2010	Kabunan	DESA	62182
5736	454	35.22.13.2011	Sobontoro	DESA	62182
5737	454	35.22.13.2012	Suwaloh	DESA	62182
5738	454	35.22.13.2013	Balenrejo	DESA	62182
5739	454	35.22.13.2014	Margomulyo	DESA	62168
5740	454	35.22.13.2015	Lengkong	DESA	62182
5741	454	35.22.13.2016	Mulyoagung	DESA	62182
5742	454	35.22.13.2017	Sekaran	DESA	62182
5743	454	35.22.13.2018	Prambatan	DESA	62182
5744	454	35.22.13.2019	Kedungdowo	DESA	62182
5745	454	35.22.13.2020	Kedungbondo	DESA	62182
5746	454	35.22.13.2021	Pilanggede	DESA	62182
5747	454	35.22.13.2022	Sarirejo	DESA	62182
5748	454	35.22.13.2023	Mulyorejo	DESA	62182
5749	455	35.22.14.2001	Kumpulrejo	DESA	62181
5750	455	35.22.14.2002	Bendo	DESA	62181
5751	455	35.22.14.2003	Padangmentoyo	DESA	62181
5752	455	35.22.14.2004	Tapelan	DESA	62181
5753	455	35.22.14.2005	Bangilan	DESA	62181
5754	455	35.22.14.2006	Sembung	DESA	62181
5755	455	35.22.14.2007	Tanjungharjo	DESA	62181
5756	455	35.22.14.2008	Wedi	DESA	62181
5757	455	35.22.14.2009	Plesungan	DESA	62181
5758	455	35.22.14.2010	Kedaton	DESA	62181
5759	455	35.22.14.2011	Kapas	DESA	62181
5760	455	35.22.14.2012	Semenpinggir	DESA	62181
5761	455	35.22.14.2013	Bogo	DESA	62181
5762	455	35.22.14.2014	Bakalan	DESA	62181
5763	455	35.22.14.2015	Mojodeso	DESA	62181
5764	455	35.22.14.2016	Sukowati	DESA	62181
5765	455	35.22.14.2017	Kalianyar	DESA	62181
5766	455	35.22.14.2018	Tikusan	DESA	62181
5767	455	35.22.14.2019	Ngampel	DESA	62181
5768	455	35.22.14.2020	Sambiroto	DESA	62181
5769	455	35.22.14.2021	Klampok	DESA	62181
5770	456	35.22.15.1001	Jetak	KELURAHAN	62114
5771	456	35.22.15.1004	Mojokampung	KELURAHAN	62119
5772	456	35.22.15.1005	Kepatihan	KELURAHAN	62111
5773	456	35.22.15.1006	Sumbang	KELURAHAN	62115
5774	456	35.22.15.1007	Klangon	KELURAHAN	62113
5775	456	35.22.15.1009	Ledok Kulon	KELURAHAN	62112
5776	456	35.22.15.1010	Ledok Wetan	KELURAHAN	62112
5777	456	35.22.15.1011	Kadipaten	KELURAHAN	62111
5778	456	35.22.15.1012	Ngrowo	KELURAHAN	62119
5779	456	35.22.15.1013	Karangpacar	KELURAHAN	62119
5780	456	35.22.15.1014	Banjarejo	KELURAHAN	62118
5781	456	35.22.15.2002	Pacul	DESA	62114
5782	456	35.22.15.2003	Sukorejo	DESA	62115
5783	456	35.22.15.2008	Kauman	DESA	62113
5784	456	35.22.15.2015	Campurejo	DESA	62119
5785	456	35.22.15.2016	Mulyoagung	DESA	62119
5786	456	35.22.15.2017	Kalirejo	DESA	62119
5787	456	35.22.15.2018	Semanding	DESA	62119
5788	457	35.22.16.2006	Kalitidu	DESA	62152
5789	457	35.22.16.2007	Sumengko	DESA	62152
5790	457	35.22.16.2008	Mlaten	DESA	62152
5791	457	35.22.16.2009	Talok	DESA	62152
5792	457	35.22.16.2010	Brenggolo	DESA	62152
5793	457	35.22.16.2011	Grebegan	DESA	62152
5794	457	35.22.16.2012	Wotanngare	DESA	62152
5795	457	35.22.16.2013	Panjunan	DESA	62152
5796	457	35.22.16.2014	Mayanggeneng	DESA	62152
5797	457	35.22.16.2015	Mayangrejo	DESA	62152
5798	457	35.22.16.2016	Pilangsari	DESA	62152
5799	457	35.22.16.2017	Mojosari	DESA	62152
5800	457	35.22.16.2018	Pungpungan	DESA	62152
5801	457	35.22.16.2019	Ngujo	DESA	62152
5802	457	35.22.16.2020	Leran	DESA	62152
5803	457	35.22.16.2021	Sukoharjo	DESA	62152
5804	457	35.22.16.2022	Ngringinrejo	DESA	62152
5805	457	35.22.16.2023	Mojo	DESA	62152
5806	458	35.22.17.2001	Dukohlor	DESA	62153
5807	458	35.22.17.2002	Kacangan	DESA	62153
5808	458	35.22.17.2003	Kemiri	DESA	62153
5809	458	35.22.17.2004	Petak	DESA	62153
5810	458	35.22.17.2005	Sudah	DESA	62153
5811	458	35.22.17.2006	Rendeng	DESA	62153
5812	458	35.22.17.2007	Banaran	DESA	62153
5813	458	35.22.17.2008	Ngujung	DESA	62153
5814	458	35.22.17.2009	Sumberejo	DESA	62153
5815	458	35.22.17.2010	Tambakromo	DESA	62153
5816	458	35.22.17.2011	Tinawun	DESA	62153
5817	458	35.22.17.2012	Kedungrejo	DESA	62153
5818	458	35.22.17.2013	Ketileng	DESA	62153
5819	458	35.22.17.2014	Malo	DESA	62153
5820	458	35.22.17.2015	Sukorejo	DESA	62153
5821	458	35.22.17.2016	Kliteh	DESA	62153
5822	458	35.22.17.2017	Trembes	DESA	62153
5823	458	35.22.17.2018	Semlaran	DESA	62153
5824	458	35.22.17.2019	Tanggir	DESA	62153
5825	458	35.22.17.2020	Tulungagung	DESA	62153
5826	459	35.22.18.2001	Pelem	DESA	62161
5827	459	35.22.18.2002	Ngrejeng	DESA	62161
5828	459	35.22.18.2003	Tlatah	DESA	62161
5829	459	35.22.18.2004	Kaliombo	DESA	62161
5830	459	35.22.18.2005	Tinumpuk	DESA	62161
5831	459	35.22.18.2006	Punggur	DESA	62161
5832	459	35.22.18.2007	Sedahkidul	DESA	62161
5833	459	35.22.18.2008	Pojok	DESA	62161
5834	459	35.22.18.2009	Purwosari	DESA	62161
5835	459	35.22.18.2010	Gapluk	DESA	62161
5836	459	35.22.18.2011	Kuniran	DESA	62161
5837	459	35.22.18.2012	Donan	DESA	62161
5838	460	35.22.19.2001	Tebon	DESA	62162
5839	460	35.22.19.2002	Prangi	DESA	62162
5840	460	35.22.19.2003	Purworejo	DESA	62162
5841	460	35.22.19.2004	Ngeper	DESA	62162
5842	460	35.22.19.2005	Ngasinan	DESA	62162
5843	460	35.22.19.2006	Cendono	DESA	62162
5844	460	35.22.19.2007	Sidorejo	DESA	62162
5845	460	35.22.19.2008	Nguken	DESA	62162
5846	460	35.22.19.2009	Dengok	DESA	62162
5847	460	35.22.19.2010	Padangan	DESA	62162
5848	460	35.22.19.2011	Kuncen	DESA	62162
5849	460	35.22.19.2012	Sonorejo	DESA	62162
5850	460	35.22.19.2013	Ngradin	DESA	62162
5851	460	35.22.19.2014	Banjarejo	DESA	62162
5852	460	35.22.19.2015	Kebonagung	DESA	62162
5853	460	35.22.19.2016	Kendung	DESA	62162
5854	461	35.22.20.2001	Batokan	DESA	62164
5855	461	35.22.20.2002	Betet	DESA	62164
5856	461	35.22.20.2003	Tembeling	DESA	62164
5857	461	35.22.20.2004	Sidomukti	DESA	62164
5858	461	35.22.20.2005	Besah	DESA	62164
5859	461	35.22.20.2006	Sambeng	DESA	62164
5860	461	35.22.20.2007	Ngaglik	DESA	62164
5861	461	35.22.20.2008	Kasiman	DESA	62164
5862	461	35.22.20.2009	Sekaran	DESA	62164
5863	461	35.22.20.2010	Tambakmerak	DESA	62164
5864	462	35.22.21.2001	Kedungsumber	DESA	62184
5865	462	35.22.21.2002	Kedungsari	DESA	62184
5866	462	35.22.21.2003	Papringan	DESA	62184
5867	462	35.22.21.2004	Soko	DESA	62184
5868	462	35.22.21.2005	Pandantoyo	DESA	62184
5869	462	35.22.21.2006	Belun	DESA	62184
5870	462	35.22.21.2007	Temayang	DESA	62184
5871	462	35.22.21.2008	Bakulan	DESA	62184
5872	462	35.22.21.2009	Jono	DESA	62184
5873	462	35.22.21.2010	Ngujung	DESA	62184
5874	462	35.22.21.2011	Buntalan	DESA	62184
5875	462	35.22.21.2012	Pancur	DESA	62184
5876	463	35.22.22.2001	Kalangan	DESA	62168
5877	463	35.22.22.2002	Ngelo	DESA	62168
5878	463	35.22.22.2003	Margomulyo	DESA	62168
5879	463	35.22.22.2004	Sumberjo	DESA	62168
5880	463	35.22.22.2005	Meduri	DESA	62168
5881	463	35.22.22.2006	Geneng	DESA	62168
5882	464	35.22.23.2001	Banjarsari	DESA	62155
5883	464	35.22.23.2002	Tulungrejo	DESA	62155
5884	464	35.22.23.2003	Trucuk	DESA	62155
5885	464	35.22.23.2004	Mori	DESA	62155
5886	464	35.22.23.2005	Padang	DESA	62155
5887	464	35.22.23.2006	Sumberejo	DESA	62191
5888	464	35.22.23.2007	Guyangan	DESA	62155
5889	464	35.22.23.2008	Sranak	DESA	62155
5890	464	35.22.23.2009	Sumbangtimun	DESA	62155
5891	464	35.22.23.2010	Kanten	DESA	62155
5892	464	35.22.23.2011	Kandangan	DESA	62155
5893	464	35.22.23.2012	Pagerwesi	DESA	62155
5894	465	35.22.24.2001	Semawot	DESA	62185
5895	465	35.22.24.2002	Kalicilik	DESA	62185
5896	465	35.22.24.2003	Sukosewu	DESA	62185
5897	465	35.22.24.2004	Klepek	DESA	62185
5898	465	35.22.24.2005	Tegalkodo	DESA	62185
5899	465	35.22.24.2006	Sitiaji	DESA	62185
5900	465	35.22.24.2007	Purwoasri	DESA	62185
5901	465	35.22.24.2008	Pacing	DESA	62185
5902	465	35.22.24.2009	Jumput	DESA	62185
5903	465	35.22.24.2010	Duyungan	DESA	62185
5904	465	35.22.24.2011	Semenkidul	DESA	62185
5905	465	35.22.24.2012	Sidodadi	DESA	62185
5906	465	35.22.24.2013	Sidorejo	DESA	62185
5907	465	35.22.24.2014	Sumberjokidul	DESA	62185
5908	466	35.22.25.2001	Kawengan	DESA	62160
5909	466	35.22.25.2002	Wonocolo	DESA	62160
5910	466	35.22.25.2003	Hargomulyo	DESA	62160
5911	466	35.22.25.2004	Kedewan	DESA	62160
5912	466	35.22.25.2005	Beji	DESA	62160
5913	467	35.22.26.2001	Krondonan	DESA	62173
5914	467	35.22.26.2002	Jari	DESA	62173
5915	467	35.22.26.2003	Sambongrejo	DESA	62173
5916	467	35.22.26.2004	Pajeng	DESA	62173
5917	467	35.22.26.2005	Gondang	DESA	62173
5918	467	35.22.26.2006	Senganten	DESA	62173
5919	467	35.22.26.2007	Pragelan	DESA	62173
5920	468	35.22.27.2001	Bobol	DESA	62169
5921	468	35.22.27.2002	Miyono	DESA	62169
5922	468	35.22.27.2003	Sekar	DESA	62169
5923	468	35.22.27.2004	Klino	DESA	62169
5924	468	35.22.27.2005	Deling	DESA	62169
5925	468	35.22.27.2006	Bareng	DESA	62169
5926	469	35.22.28.2001	Gayam	DESA	62154
5927	469	35.22.28.2002	Begadon	DESA	62154
5928	469	35.22.28.2003	Ringintunggal	DESA	62154
5929	469	35.22.28.2004	Mojodelik	DESA	62154
5930	469	35.22.28.2005	Brabowan	DESA	62154
5931	469	35.22.28.2006	Bonorejo	DESA	62154
5932	469	35.22.28.2007	Beged	DESA	62152
5933	469	35.22.28.2008	Katur	DESA	62152
5934	469	35.22.28.2009	Ngraho	DESA	62152
5935	469	35.22.28.2010	Sudu	DESA	62152
5936	469	35.22.28.2011	Cengungklung	DESA	62152
5937	469	35.22.28.2012	Manukan	DESA	62152
5938	470	35.23.01.2001	Jlodro	DESA	62363
5939	470	35.23.01.2002	Sokogunung	DESA	62363
5940	470	35.23.01.2003	Jamprong	DESA	62363
5941	470	35.23.01.2004	Tawaran	DESA	62363
5942	470	35.23.01.2005	Sidomukti	DESA	62363
5943	470	35.23.01.2006	Bendonglateng	DESA	62363
5944	470	35.23.01.2007	Sidohasri	DESA	62363
5945	470	35.23.01.2008	Sidorejo	DESA	62363
5946	470	35.23.01.2009	Sokogrenjeng	DESA	62363
5947	471	35.23.02.2001	Kebonharjo	DESA	62362
5948	471	35.23.02.2002	Wangi	DESA	62362
5949	471	35.23.02.2003	Ketodan	DESA	62362
5950	471	35.23.02.2004	Karangtengah	DESA	62362
5951	471	35.23.02.2005	Bader	DESA	62362
5952	471	35.23.02.2006	Paseyan	DESA	62362
5953	471	35.23.02.2007	Besowo	DESA	62362
5954	471	35.23.02.2008	Jombok	DESA	62362
5955	471	35.23.02.2009	Sadang	DESA	62362
5956	471	35.23.02.2010	Wotsogo	DESA	62362
5957	471	35.23.02.2011	Ngepon	DESA	62362
5958	471	35.23.02.2012	Sugihan	DESA	62362
5959	471	35.23.02.2013	Sidomulyo	DESA	62362
5960	471	35.23.02.2014	Kedungmakam	DESA	62362
5961	471	35.23.02.2015	Demit	DESA	62362
5962	471	35.23.02.2016	Jatiklabang	DESA	62362
5963	471	35.23.02.2017	Sekaran	DESA	62362
5964	471	35.23.02.2018	Dingil	DESA	62362
5965	472	35.23.03.2001	Klakeh	DESA	62364
5966	472	35.23.03.2002	Bate	DESA	62364
5967	472	35.23.03.2003	Sidotentrem	DESA	62364
5968	472	35.23.03.2004	Kedungjambangan	DESA	62364
5969	472	35.23.03.2005	Kablukan	DESA	62364
5970	472	35.23.03.2006	Sidokumpul	DESA	62364
5971	472	35.23.03.2007	Bangilan	DESA	62364
5972	472	35.23.03.2008	Sidodadi	DESA	62364
5973	472	35.23.03.2009	Kumpulrejo	DESA	62364
5974	472	35.23.03.2010	Banjarworo	DESA	62364
5975	472	35.23.03.2011	Ngrojo	DESA	62364
5976	472	35.23.03.2012	Weden	DESA	62364
5977	472	35.23.03.2013	Kedungharjo	DESA	62364
5978	472	35.23.03.2014	Kedungmulyo	DESA	62364
5979	473	35.23.04.2001	Tlogoagung	DESA	62354
5980	473	35.23.04.2002	Ngujuran	DESA	62354
5981	473	35.23.04.2003	Latsari	DESA	62354
5982	473	35.23.04.2004	Sukolilo	DESA	62354
5983	473	35.23.04.2005	Tenggerkulon	DESA	62354
5984	473	35.23.04.2006	Bulujowo	DESA	62354
5985	473	35.23.04.2007	Siding	DESA	62354
5986	473	35.23.04.2008	Tergambang	DESA	62354
5987	473	35.23.04.2009	Bulumeduro	DESA	62354
5988	473	35.23.04.2010	Banjarjo	DESA	62354
5989	473	35.23.04.2011	Boncong	DESA	62354
5990	473	35.23.04.2012	Jatisari	DESA	62354
5991	473	35.23.04.2013	Sumberan	DESA	62354
5992	473	35.23.04.2014	Kayen	DESA	62354
5993	473	35.23.04.2015	Bogorejo	DESA	62354
5994	473	35.23.04.2016	Sembungin	DESA	62354
5995	473	35.23.04.2017	Karangrejo	DESA	62354
5996	473	35.23.04.2018	Sukoharjo	DESA	62354
5997	473	35.23.04.2019	Pugoh	DESA	62354
5998	473	35.23.04.2020	Bancar	DESA	62354
5999	473	35.23.04.2021	Ngampelrejo	DESA	62354
6000	473	35.23.04.2022	Sidomulyo	DESA	62354
6001	473	35.23.04.2023	Margosuko	DESA	62354
6002	473	35.23.04.2024	Cingklung	DESA	62354
6003	474	35.23.05.2001	Medalem	DESA	62365
6004	474	35.23.05.2002	Jatisari	DESA	62365
6005	474	35.23.05.2003	Kaligede	DESA	62365
6006	474	35.23.05.2004	Banyuurip	DESA	62365
6007	474	35.23.05.2005	Leran	DESA	62365
6008	474	35.23.05.2006	Wonosari	DESA	62365
6009	474	35.23.05.2007	Sendang	DESA	62365
6010	474	35.23.05.2008	Wanglukulon	DESA	62365
6011	474	35.23.05.2009	Wangluwetan	DESA	62365
6012	474	35.23.05.2010	Sidoharjo	DESA	62365
6013	474	35.23.05.2011	Rayung	DESA	62365
6014	474	35.23.05.2012	Katerban	DESA	62365
6015	475	35.23.06.2001	Dikir	DESA	62353
6016	475	35.23.06.2002	Ngulahan	DESA	62353
6017	475	35.23.06.2003	Plajan	DESA	62353
6018	475	35.23.06.2004	Mander	DESA	62353
6019	475	35.23.06.2005	Belikanget	DESA	62353
6020	475	35.23.06.2006	Cokrowati	DESA	62353
6021	475	35.23.06.2007	Pulogede	DESA	62353
6022	475	35.23.06.2008	Gadon	DESA	62353
6023	475	35.23.06.2009	Sotang	DESA	62353
6024	475	35.23.06.2010	Pabeyan	DESA	62353
6025	475	35.23.06.2011	Klutuk	DESA	62353
6026	475	35.23.06.2012	Tambakboyo	DESA	62353
6027	475	35.23.06.2013	Dasin	DESA	62353
6028	475	35.23.06.2014	Kenanti	DESA	62353
6029	475	35.23.06.2015	Sawir	DESA	62353
6030	475	35.23.06.2016	Sobontoro	DESA	62353
6031	475	35.23.06.2017	Merkawang	DESA	62353
6032	475	35.23.06.2018	Glondonggede	DESA	62353
6033	476	35.23.07.2001	Lajo Kidul	DESA	62361
6034	476	35.23.07.2002	Lajo Lor	DESA	62361
6035	476	35.23.07.2003	Tanggir	DESA	62361
6036	476	35.23.07.2004	Tanjungrejo	DESA	62361
6037	476	35.23.07.2005	Binangun	DESA	62361
6038	476	35.23.07.2006	Mergosari	DESA	62361
6039	476	35.23.07.2007	Mulyoagung	DESA	62361
6040	476	35.23.07.2008	Tunggulrejo	DESA	62361
6041	476	35.23.07.2009	Tingkis	DESA	62361
6042	476	35.23.07.2010	Mulyorejo	DESA	62361
6043	476	35.23.07.2011	Saringembat	DESA	62361
6044	476	35.23.07.2012	Kedungjambe	DESA	62361
6045	477	35.23.08.2001	Gemulung	DESA	62356
6046	477	35.23.08.2002	Sidonganti	DESA	62356
6047	477	35.23.08.2003	Trantang	DESA	62356
6048	477	35.23.08.2004	Wolutengah	DESA	62356
6049	477	35.23.08.2005	Tenggerwetan	DESA	62356
6050	477	35.23.08.2006	Gaji	DESA	62356
6051	477	35.23.08.2007	Hargoretno	DESA	62356
6052	477	35.23.08.2008	Margorejo	DESA	62356
6053	477	35.23.08.2009	Kedungrejo	DESA	62356
6054	477	35.23.08.2010	Jarorejo	DESA	62356
6055	477	35.23.08.2011	Mliwang	DESA	62356
6056	477	35.23.08.2012	Kasiman	DESA	62356
6057	477	35.23.08.2013	Margomulyo	DESA	62356
6058	477	35.23.08.2014	Temayang	DESA	62356
6059	477	35.23.08.2015	Sumberarum	DESA	62356
6060	477	35.23.08.2016	Karanglo	DESA	62356
6061	477	35.23.08.2017	Padasan	DESA	62356
6062	478	35.23.09.2001	Sembung	DESA	62366
6063	478	35.23.09.2002	Kemlaten	DESA	62366
6064	478	35.23.09.2003	Sukorejo	DESA	62366
6065	478	35.23.09.2004	Ngawun	DESA	62366
6066	478	35.23.09.2005	Mergoasri	DESA	62366
6067	478	35.23.09.2006	Kumpulrejo	DESA	62366
6068	478	35.23.09.2007	Parangbatu	DESA	62366
6069	478	35.23.09.2008	Wukirharjo	DESA	62366
6070	478	35.23.09.2009	Cengkong	DESA	62366
6071	478	35.23.09.2010	Brangkal	DESA	62366
6072	478	35.23.09.2011	Margorejo	DESA	62366
6073	478	35.23.09.2012	Dagangan	DESA	62366
6074	478	35.23.09.2013	Suciharjo	DESA	62366
6075	478	35.23.09.2014	Pacing	DESA	62366
6076	478	35.23.09.2015	Selogabus	DESA	62366
6077	478	35.23.09.2016	Sugihwaras	DESA	62366
6078	478	35.23.09.2017	Sendangrejo	DESA	62366
6079	478	35.23.09.2018	Mojomalang	DESA	62366
6080	479	35.23.10.2001	Guwoterus	DESA	62357
6081	479	35.23.10.2002	Nguluhan	DESA	62357
6082	479	35.23.10.2003	Tanggulangin	DESA	62357
6083	479	35.23.10.2004	Manjung	DESA	62357
6084	479	35.23.10.2005	Talangkembar	DESA	62357
6085	479	35.23.10.2006	Montongsekar	DESA	62357
6086	479	35.23.10.2007	Pakel	DESA	62357
6087	479	35.23.10.2008	Sumurgung	DESA	62357
6088	479	35.23.10.2009	Bringin	DESA	62357
6089	479	35.23.10.2010	Pucangan	DESA	62357
6090	479	35.23.10.2011	Maindu	DESA	62357
6091	479	35.23.10.2012	Jetak	DESA	62357
6092	479	35.23.10.2013	Talun	DESA	62357
6093	480	35.23.11.2001	Tluwe	DESA	62372
6094	480	35.23.11.2002	Wadung	DESA	62372
6095	480	35.23.11.2003	Jati	DESA	62372
6096	480	35.23.11.2004	Menilo	DESA	62372
6097	480	35.23.11.2005	Cekalang	DESA	62372
6098	480	35.23.11.2006	Pandanagung	DESA	62372
6099	480	35.23.11.2007	Prambontergayang	DESA	62372
6100	480	35.23.11.2008	Klumpit	DESA	62372
6101	480	35.23.11.2009	Simo	DESA	62372
6102	480	35.23.11.2010	Mentoro	DESA	62372
6103	480	35.23.11.2012	Kendalrejo	DESA	62372
6104	480	35.23.11.2013	Nguruan	DESA	62372
6105	480	35.23.11.2014	Jegulo	DESA	62372
6106	480	35.23.11.2015	Sokosari	DESA	62372
6107	480	35.23.11.2016	Bangunrejo	DESA	62372
6108	480	35.23.11.2017	Mojoagung	DESA	62372
6109	480	35.23.11.2019	Gununganyar	DESA	62372
6110	480	35.23.11.2020	Sumurcinde	DESA	62372
6111	480	35.23.11.2021	Pandanwangi	DESA	62372
6112	480	35.23.11.2022	Sandingrowo	DESA	62372
6113	480	35.23.11.2023	Rahayu	DESA	62372
6114	480	35.23.11.2024	Glagahsari	DESA	62372
6115	480	35.23.11.2025	Kenongosari	DESA	62372
6116	481	35.23.12.2001	Karangasem	DESA	62352
6117	481	35.23.12.2002	Socorejo	DESA	62352
6118	481	35.23.12.2003	Temaji	DESA	62352
6119	481	35.23.12.2004	Purworejo	DESA	62352
6120	481	35.23.12.2005	Tasikharjo	DESA	62352
6121	481	35.23.12.2006	Sumurgeneng	DESA	62352
6122	481	35.23.12.2007	Suwalan	DESA	62352
6123	481	35.23.12.2008	Remen	DESA	62352
6124	481	35.23.12.2009	Beji	DESA	62352
6125	481	35.23.12.2010	Wadung	DESA	62352
6126	481	35.23.12.2011	Rawasan	DESA	62352
6344	495	35.24.06.2002	Kalen	DESA	62272
6127	481	35.23.12.2012	Mentoso	DESA	62352
6128	481	35.23.12.2013	Jenggolo	DESA	62352
6129	481	35.23.12.2014	Kaliuntu	DESA	62352
6130	481	35.23.12.2015	Sekardadi	DESA	62352
6131	481	35.23.12.2016	Jenu	DESA	62352
6132	481	35.23.12.2017	Sugihwaras	DESA	62352
6133	482	35.23.13.2001	Tlogowaru	DESA	62355
6134	482	35.23.13.2002	Tobo	DESA	62355
6135	482	35.23.13.2003	Temandang	DESA	62355
6136	482	35.23.13.2004	Tuwiri Wetan	DESA	62355
6137	482	35.23.13.2005	Pongpongan	DESA	62355
6138	482	35.23.13.2006	Tuwiri Kulon	DESA	62355
6139	482	35.23.13.2007	Sugihan	DESA	62355
6140	482	35.23.13.2008	Senori	DESA	62365
6141	482	35.23.13.2009	Sembungrejo	DESA	62355
6142	482	35.23.13.2010	Kapu	DESA	62355
6143	482	35.23.13.2011	Tahulu	DESA	62355
6144	482	35.23.13.2012	Tegalrejo	DESA	62355
6145	482	35.23.13.2013	Borehbangle	DESA	62355
6146	482	35.23.13.2014	Sambonggede	DESA	62355
6147	482	35.23.13.2015	Sumber	DESA	62355
6148	482	35.23.13.2016	Mandirejo	DESA	62355
6149	482	35.23.13.2017	Sendanghaji	DESA	62355
6150	482	35.23.13.2018	Bogorejo	DESA	62355
6151	482	35.23.13.2019	Sumberjo	DESA	62355
6152	483	35.23.14.2004	Kebonagung	DESA	62370
6153	483	35.23.14.2005	Pekuwon	DESA	62370
6154	483	35.23.14.2007	Rengel	DESA	62370
6155	483	35.23.14.2008	Maibit	DESA	62370
6156	483	35.23.14.2009	Bulurejo	DESA	62370
6157	483	35.23.14.2010	Karangtinoto	DESA	62370
6158	483	35.23.14.2011	Sawahan	DESA	62370
6159	483	35.23.14.2013	Kanorejo	DESA	62370
6160	483	35.23.14.2014	Tambakrejo	DESA	62370
6161	483	35.23.14.2016	Ngadirejo	DESA	62370
6162	483	35.23.14.2017	Sumberejo	DESA	62370
6163	483	35.23.14.2018	Punggulrejo	DESA	62370
6164	483	35.23.14.2019	Campurejo	DESA	62370
6165	483	35.23.14.2020	Banjaragung	DESA	62370
6166	483	35.23.14.2021	Banjararum	DESA	62370
6167	483	35.23.14.2022	Prambonwetan	DESA	62370
6168	484	35.23.15.1006	Karang	KELURAHAN	62381
6169	484	35.23.15.1015	Gedongombo	KELURAHAN	62381
6170	484	35.23.15.2001	Jadi	DESA	62381
6171	484	35.23.15.2002	Boto	DESA	62381
6172	484	35.23.15.2003	Prunggahan Kulon	DESA	62381
6173	484	35.23.15.2004	Tegalagung	DESA	62381
6174	484	35.23.15.2009	Bektiharjo	DESA	62381
6175	484	35.23.15.2010	Ngino	DESA	62381
6176	484	35.23.15.2011	Prunggahan Wetan	DESA	62381
6177	484	35.23.15.2012	Sambongrejo	DESA	62381
6178	484	35.23.15.2013	Semanding	DESA	62381
6179	484	35.23.15.2014	Bejagung	DESA	62381
6180	484	35.23.15.2016	Penambangan	DESA	62381
6181	484	35.23.15.2017	Genaharjo	DESA	62381
6182	484	35.23.15.2018	Kowang	DESA	62381
6183	484	35.23.15.2019	Tunah	DESA	62381
6184	484	35.23.15.2020	Gesing	DESA	62381
6185	485	35.23.16.1003	Mondokan	KELURAHAN	62319
6186	485	35.23.16.1005	Perbon	KELURAHAN	62319
6187	485	35.23.16.1006	Latsari	KELURAHAN	62314
6188	485	35.23.16.1007	Karangsari	KELURAHAN	62314
6189	485	35.23.16.1008	Kingking	KELURAHAN	62313
6190	485	35.23.16.1009	Ronggomulyo	KELURAHAN	62313
6191	485	35.23.16.1010	Sidorejo	KELURAHAN	62315
6192	485	35.23.16.1011	Doromukti	KELURAHAN	62316
6193	485	35.23.16.1012	Sidomulyo	KELURAHAN	62312
6194	485	35.23.16.1013	Kutorejo	KELURAHAN	62311
6195	485	35.23.16.1014	Kebonsari	KELURAHAN	62317
6196	485	35.23.16.1015	Sendangharjo	KELURAHAN	62319
6197	485	35.23.16.1016	Baturetno	KELURAHAN	62318
6198	485	35.23.16.1017	Sukolilo	KELURAHAN	62318
6199	485	35.23.16.2001	Sumurgung	DESA	62319
6200	485	35.23.16.2002	Sugiharjo	DESA	62319
6201	485	35.23.16.2004	Kembangbilo	DESA	62319
6202	486	35.23.17.2001	Trutup	DESA	62382
6203	486	35.23.17.2002	Kesamben	DESA	62382
6204	486	35.23.17.2003	Kepohagung	DESA	62382
6205	486	35.23.17.2004	Kedungrojo	DESA	62382
6206	486	35.23.17.2005	Sumurjalak	DESA	62382
6207	486	35.23.17.2006	Sembungrejo	DESA	62382
6208	486	35.23.17.2007	Sumberagung	DESA	62382
6209	486	35.23.17.2008	Cangkring	DESA	62382
6210	486	35.23.17.2009	Plumpang	DESA	62382
6211	486	35.23.17.2010	Plandirejo	DESA	62382
6212	486	35.23.17.2011	Ngrayung	DESA	62382
6213	486	35.23.17.2012	Bandungrejo	DESA	62382
6214	486	35.23.17.2013	Jatimulyo	DESA	62382
6215	486	35.23.17.2014	Klotok	DESA	62382
6216	486	35.23.17.2015	Magersari	DESA	62382
6217	486	35.23.17.2016	Kebomlati	DESA	62382
6218	486	35.23.17.2017	Penidon	DESA	62382
6219	486	35.23.17.2018	Kedungsoko	DESA	62382
6220	487	35.23.18.1001	Panyuran	KELURAHAN	62391
6221	487	35.23.18.2002	Tasikmadu	DESA	62391
6222	487	35.23.18.2003	Tegalbang	DESA	62391
6223	487	35.23.18.2004	Sumurgung	DESA	62391
6224	487	35.23.18.2005	Kradenan	DESA	62391
6225	487	35.23.18.2006	Dawung	DESA	62391
6226	487	35.23.18.2007	Cendoro	DESA	62391
6227	487	35.23.18.2008	Ngimbang	DESA	62391
6228	487	35.23.18.2009	Pucangan	DESA	62391
6229	487	35.23.18.2010	Gesikharjo	DESA	62391
6230	487	35.23.18.2011	Palang	DESA	62391
6231	487	35.23.18.2012	Glodog	DESA	62391
6232	487	35.23.18.2013	Leran Kulon	DESA	62391
6233	487	35.23.18.2014	Leran Wetan	DESA	62391
6234	487	35.23.18.2015	Wangun	DESA	62391
7327	550	35.26.16.2002	Paeng	DESA	69166
6235	487	35.23.18.2016	Karangagung	DESA	62391
6236	487	35.23.18.2017	Pliwetan	DESA	62391
6237	487	35.23.18.2018	Cepokorejo	DESA	62391
6238	487	35.23.18.2019	Ketambul	DESA	62391
6239	488	35.23.19.2001	Patihan	DESA	62383
6240	488	35.23.19.2002	Minohorejo	DESA	62383
6241	488	35.23.19.2003	Mrutuk	DESA	62383
6242	488	35.23.19.2004	Compreng	DESA	62383
6243	488	35.23.19.2005	Sumberjo	DESA	62383
6244	488	35.23.19.2006	Ngadipuro	DESA	62383
6245	488	35.23.19.2007	Ngadirejo	DESA	62383
6246	488	35.23.19.2008	Bunut	DESA	62383
6247	488	35.23.19.2009	Widang	DESA	62383
6248	488	35.23.19.2010	Banjar	DESA	62383
6249	488	35.23.19.2011	Tegalsari	DESA	62383
6250	488	35.23.19.2012	Mlangi	DESA	62383
6251	488	35.23.19.2013	Simorejo	DESA	62383
6252	488	35.23.19.2014	Kedungharjo	DESA	62383
6253	488	35.23.19.2015	Kujung	DESA	62383
6254	488	35.23.19.2016	Tegalrejo	DESA	62383
6255	489	35.23.20.2001	Ngarum	DESA	62371
6256	489	35.23.20.2002	Ngrejeng	DESA	62371
6257	489	35.23.20.2003	Grabagan	DESA	62371
6258	489	35.23.20.2004	Waleran	DESA	62371
6259	489	35.23.20.2005	Banyubang	DESA	62371
6260	489	35.23.20.2006	Gesikan	DESA	62371
6261	489	35.23.20.2007	Ngandong	DESA	62371
6262	489	35.23.20.2008	Dahor	DESA	62371
6263	489	35.23.20.2009	Dermawuharjo	DESA	62371
6264	489	35.23.20.2010	Menyunyur	DESA	62371
6265	489	35.23.20.2011	Pakis	DESA	62371
6266	490	35.24.01.2001	Sembung	DESA	62276
6267	490	35.24.01.2002	Banggle	DESA	62276
6268	490	35.24.01.2003	Kedungkumpul	DESA	62276
6269	490	35.24.01.2004	Sukorame	DESA	62276
6270	490	35.24.01.2005	Mragel	DESA	62276
6271	490	35.24.01.2006	Kedungrejo	DESA	62276
6272	490	35.24.01.2007	Sewor	DESA	62276
6273	490	35.24.01.2008	Wedoro	DESA	62276
6274	490	35.24.01.2009	Pendowokumpul	DESA	62276
6275	491	35.24.02.2001	Talunrejo	DESA	62274
6276	491	35.24.02.2002	Banjargondang	DESA	62274
6277	491	35.24.02.2003	Bluluk	DESA	62274
6278	491	35.24.02.2004	Cangkring	DESA	62274
6279	491	35.24.02.2005	Bronjong	DESA	62274
6280	491	35.24.02.2006	Songowareng	DESA	62274
6281	491	35.24.02.2007	Kuwurejo	DESA	62274
6282	491	35.24.02.2008	Sumberbanjar	DESA	62274
6283	491	35.24.02.2009	Primpen	DESA	62274
6284	492	35.24.03.2001	Jegreg	DESA	62275
6285	492	35.24.03.2002	Kedungpengaron	DESA	62275
6286	492	35.24.03.2003	Sumberagung	DESA	62275
6287	492	35.24.03.2004	Kedunglerep	DESA	62275
6288	492	35.24.03.2005	Jatipayak	DESA	62275
6289	492	35.24.03.2006	Kedungwaras	DESA	62275
6290	492	35.24.03.2007	Sidomulyo	DESA	62275
6291	492	35.24.03.2008	Sambangrejo	DESA	62275
6292	492	35.24.03.2009	Medalem	DESA	62275
6293	492	35.24.03.2010	Sidodowo	DESA	62275
6294	492	35.24.03.2011	Mojorejo	DESA	62275
6295	492	35.24.03.2012	Sambungrejo	DESA	62275
6296	492	35.24.03.2013	Kedungrejo	DESA	62275
6297	492	35.24.03.2014	Kacangan	DESA	62275
6298	492	35.24.03.2015	Nguwok	DESA	62275
6299	492	35.24.03.2016	Pule	DESA	62275
6300	492	35.24.03.2017	Yungyang	DESA	62275
6301	493	35.24.04.2001	Kedungmentawar	DESA	62273
6302	493	35.24.04.2002	Cerme	DESA	62273
6303	493	35.24.04.2003	Gebangangkrik	DESA	62273
6304	493	35.24.04.2004	Ngasemlemahbang	DESA	62273
6305	493	35.24.04.2005	Slaharwotan	DESA	62273
6306	493	35.24.04.2006	Ganggangtingan	DESA	62273
6307	493	35.24.04.2007	Jejel	DESA	62273
6308	493	35.24.04.2008	Purwokerto	DESA	62273
6309	493	35.24.04.2009	Kakatpenjalin	DESA	62273
6310	493	35.24.04.2010	Tlemang	DESA	62273
6311	493	35.24.04.2011	Mendogo	DESA	62273
6312	493	35.24.04.2012	Lawak	DESA	62273
6313	493	35.24.04.2013	Drujugurit	DESA	62273
6314	493	35.24.04.2014	Girik	DESA	62273
6315	493	35.24.04.2015	Munungrejo	DESA	62273
6316	493	35.24.04.2016	Ngimbang	DESA	62273
6317	493	35.24.04.2017	Durikedungjero	DESA	62273
6318	493	35.24.04.2018	Lamongrejo	DESA	62273
6319	493	35.24.04.2019	Sendangrejo	DESA	62273
6320	494	35.24.05.1001	Banaran	KELURAHAN	62271
6321	494	35.24.05.1003	Babat	KELURAHAN	62271
6322	494	35.24.05.2002	Karangkembang	DESA	62271
6323	494	35.24.05.2004	Pucakwangi	DESA	62271
6324	494	35.24.05.2005	Sogo	DESA	62271
6325	494	35.24.05.2006	Bedahan	DESA	62271
6326	494	35.24.05.2007	Truni	DESA	62271
6327	494	35.24.05.2008	Gendongkulon	DESA	62271
6328	494	35.24.05.2009	Plaosan	DESA	62271
6329	494	35.24.05.2010	Trepan	DESA	62271
6330	494	35.24.05.2011	Kuripan	DESA	62271
6331	494	35.24.05.2012	Kebalanpelang	DESA	62271
6332	494	35.24.05.2013	Sumurgenuk	DESA	62271
6333	494	35.24.05.2014	Gembong	DESA	62271
6334	494	35.24.05.2015	Bulumargi	DESA	62271
6335	494	35.24.05.2016	Datinawong	DESA	62271
6336	494	35.24.05.2017	Kebalandono	DESA	62271
6337	494	35.24.05.2018	Patihan	DESA	62271
6338	494	35.24.05.2019	Moropelang	DESA	62271
6339	494	35.24.05.2020	Keyongan	DESA	62271
6340	494	35.24.05.2021	Sambangan	DESA	62271
6341	494	35.24.05.2022	Tritunggal	DESA	62271
6342	494	35.24.05.2023	Kebonagung	DESA	62271
6343	495	35.24.06.2001	Dradahblumbang	DESA	62272
6345	495	35.24.06.2003	Mojodadi	DESA	62272
6346	495	35.24.06.2004	Gunungrejo	DESA	62272
6347	495	35.24.06.2005	Warungring	DESA	62272
6348	495	35.24.06.2006	Jatidrojog	DESA	62272
6349	495	35.24.06.2007	Kradenanrejo	DESA	62272
6350	495	35.24.06.2008	Kandangrejo	DESA	62272
6351	495	35.24.06.2009	Kedungpring	DESA	62272
6352	495	35.24.06.2010	Tlanak	DESA	62272
6353	495	35.24.06.2011	Sukomalo	DESA	62272
6354	495	35.24.06.2012	Mlati	DESA	62272
6355	495	35.24.06.2013	Karangcangkring	DESA	62272
6356	495	35.24.06.2014	Mekanderejo	DESA	62272
6357	495	35.24.06.2015	Banjarejo	DESA	62272
6358	495	35.24.06.2016	Sidobangun	DESA	62272
6359	495	35.24.06.2017	Blawirejo	DESA	62272
6360	495	35.24.06.2018	Maindu	DESA	62272
6361	495	35.24.06.2019	Tenggerejo	DESA	62272
6362	495	35.24.06.2020	Majenang	DESA	62272
6363	495	35.24.06.2021	Sidomlangean	DESA	62272
6364	495	35.24.06.2022	Nglebur	DESA	62272
6365	495	35.24.06.2023	Sumengko	DESA	62272
6366	496	35.24.07.1010	Brondong	KELURAHAN	62263
6367	496	35.24.07.2001	Lohgung	DESA	62263
6368	496	35.24.07.2002	Labuhan	DESA	62263
6369	496	35.24.07.2003	Sidomukti	DESA	62263
6370	496	35.24.07.2004	Brengkok	DESA	62263
6371	496	35.24.07.2005	Tlogoretno	DESA	62263
6372	496	35.24.07.2006	Sendangharjo	DESA	62263
6373	496	35.24.07.2007	Lembor	DESA	62263
6374	496	35.24.07.2008	Sedayulawas	DESA	62263
6375	496	35.24.07.2009	Sumberagung	DESA	62263
6376	497	35.24.08.2001	Dateng	DESA	62262
6377	497	35.24.08.2002	Jabung	DESA	62262
6378	497	35.24.08.2003	Keduyung	DESA	62262
6379	497	35.24.08.2004	Centini	DESA	62262
6380	497	35.24.08.2005	Durikulon	DESA	62262
6381	497	35.24.08.2006	Pesanggrahan	DESA	62262
6382	497	35.24.08.2007	Gelap	DESA	62262
6383	497	35.24.08.2008	Mojoasem	DESA	62262
6384	497	35.24.08.2009	Siser	DESA	62262
6385	497	35.24.08.2010	Bulutigo	DESA	62262
6386	497	35.24.08.2011	Pelangwot	DESA	62262
6387	497	35.24.08.2012	Laren	DESA	62262
6388	497	35.24.08.2013	Gampangsejati	DESA	62262
6389	497	35.24.08.2014	Tamanprijeg	DESA	62262
6390	497	35.24.08.2015	Karangtawar	DESA	62262
6391	497	35.24.08.2016	Tejoasri	DESA	62262
6392	497	35.24.08.2017	Godog	DESA	62262
6393	497	35.24.08.2018	Bulubrangsi	DESA	62262
6394	497	35.24.08.2019	Karangwungulor	DESA	62262
6395	497	35.24.08.2020	Brangsi	DESA	62262
6396	498	35.24.09.2001	Besur	DESA	62260
6397	498	35.24.09.2002	Titik	DESA	62260
6398	498	35.24.09.2003	Kendal	DESA	62260
6399	498	35.24.09.2004	Keting	DESA	62260
6400	498	35.24.09.2005	Ngarum	DESA	62260
6401	498	35.24.09.2006	Kebalankulon	DESA	62260
6402	498	35.24.09.2007	Kudikan	DESA	62260
6403	498	35.24.09.2008	Jugo	DESA	62260
6404	498	35.24.09.2009	Manyar	DESA	62260
6405	498	35.24.09.2010	Trosono	DESA	62260
6406	498	35.24.09.2011	Latek	DESA	62260
6407	498	35.24.09.2012	Miru	DESA	62260
6408	498	35.24.09.2013	Sekaran	DESA	62260
6409	498	35.24.09.2014	Moro	DESA	62260
6410	498	35.24.09.2015	Karang	DESA	62260
6411	498	35.24.09.2016	Kembangan	DESA	62260
6412	498	35.24.09.2017	Siman	DESA	62260
6413	498	35.24.09.2018	Bulutengger	DESA	62260
6414	498	35.24.09.2019	Porodeso	DESA	62260
6415	498	35.24.09.2020	Bugel	DESA	62260
6416	498	35.24.09.2021	Sungegeneng	DESA	62260
6417	499	35.24.10.2001	Duriwetan	DESA	62261
6418	499	35.24.10.2002	Taji	DESA	62261
6419	499	35.24.10.2003	Brumbun	DESA	62261
6420	499	35.24.10.2004	Siwuran	DESA	62261
6421	499	35.24.10.2005	Klagensrampat	DESA	62261
6422	499	35.24.10.2006	Pangean	DESA	62261
6423	499	35.24.10.2007	Maduran	DESA	62261
6424	499	35.24.10.2008	Jangkungsomo	DESA	62261
6425	499	35.24.10.2009	Parengan	DESA	62261
6426	499	35.24.10.2010	Pangkatrejo	DESA	62261
6427	499	35.24.10.2011	Kanugrahan	DESA	62261
6428	499	35.24.10.2012	Gumantuk	DESA	62261
6429	499	35.24.10.2013	Ngayung	DESA	62261
6430	499	35.24.10.2014	Pringgoboyo	DESA	62261
6431	499	35.24.10.2015	Gedangan	DESA	62261
6432	499	35.24.10.2016	Turi	DESA	62261
6433	499	35.24.10.2017	Blumbang	DESA	62261
6434	500	35.24.11.2001	Sidokumpul	DESA	62284
6435	500	35.24.11.2002	Pasarlegi	DESA	62284
6436	500	35.24.11.2003	Semampirejo	DESA	62284
6437	500	35.24.11.2004	Wateswinangun	DESA	62284
6438	500	35.24.11.2005	Sumbersari	DESA	62284
6439	500	35.24.11.2006	Pataan	DESA	62284
6440	500	35.24.11.2007	Tenggiring	DESA	62284
6441	500	35.24.11.2008	Garung	DESA	62284
6442	500	35.24.11.2009	Wonorejo	DESA	62284
6443	500	35.24.11.2010	Ardirejo	DESA	62284
6444	500	35.24.11.2011	Sekidang	DESA	62284
6445	500	35.24.11.2012	Kedungwangi	DESA	62284
6446	500	35.24.11.2013	Jatipandak	DESA	62284
6447	500	35.24.11.2014	Candisari	DESA	62284
6448	500	35.24.11.2015	Nogojatisari	DESA	62284
6449	500	35.24.11.2016	Pamotan	DESA	62284
6450	500	35.24.11.2017	Wudi	DESA	62284
6451	500	35.24.11.2018	Barurejo	DESA	62284
6452	500	35.24.11.2019	Kedungbanjar	DESA	62284
6453	500	35.24.11.2020	Gempolmanis	DESA	62284
6454	500	35.24.11.2021	Selorejo	DESA	62284
6455	500	35.24.11.2022	Kreteranggon	DESA	62284
6456	501	35.24.12.2001	Sidobogem	DESA	62256
6457	501	35.24.12.2002	Kalitengah	DESA	62256
6458	501	35.24.12.2003	Kedungdadi	DESA	62256
6459	501	35.24.12.2004	Sidorejo	DESA	62256
6460	501	35.24.12.2005	Kedungbanjar	DESA	62256
6461	501	35.24.12.2006	Bedingin	DESA	62256
6462	501	35.24.12.2007	Bakalrejo	DESA	62256
6463	501	35.24.12.2008	Gondanglor	DESA	62256
6464	501	35.24.12.2009	Pangkatrejo	DESA	62256
6465	501	35.24.12.2010	Karangsambigalih	DESA	62256
6466	501	35.24.12.2011	Supenuh	DESA	62256
6467	501	35.24.12.2012	Lebakadi	DESA	62256
6468	501	35.24.12.2013	Deketagung	DESA	62256
6469	501	35.24.12.2014	Jubellor	DESA	62256
6470	501	35.24.12.2015	Sugio	DESA	62256
6471	501	35.24.12.2016	Daliwangun	DESA	62256
6472	501	35.24.12.2017	Jubelkidul	DESA	62256
6473	501	35.24.12.2018	Lawanganagung	DESA	62256
6474	501	35.24.12.2019	Kalipang	DESA	62256
6475	501	35.24.12.2020	German	DESA	62256
6476	501	35.24.12.2021	Sekarbagus	DESA	62256
6477	502	35.24.13.2001	Pucuk	DESA	62257
6478	502	35.24.13.2002	Gempolpading	DESA	62257
6479	502	35.24.13.2003	Kesambi	DESA	62257
6480	502	35.24.13.2004	Plososetro	DESA	62257
6481	502	35.24.13.2005	Wanar	DESA	62257
6482	502	35.24.13.2006	Karangtinggil	DESA	62257
6483	502	35.24.13.2007	Warukulon	DESA	62257
6484	502	35.24.13.2008	Waruwetan	DESA	62257
6485	502	35.24.13.2009	Kedali	DESA	62257
6486	502	35.24.13.2010	Paji	DESA	62257
6487	502	35.24.13.2011	Sumberjo	DESA	62257
6488	502	35.24.13.2012	Cungkup	DESA	62257
6489	502	35.24.13.2013	Bugoharjo	DESA	62257
6490	502	35.24.13.2014	Ngambeg	DESA	62257
6491	502	35.24.13.2015	Babatkumpul	DESA	62257
6492	502	35.24.13.2016	Tanggungan	DESA	62257
6493	502	35.24.13.2017	Padenganploso	DESA	62257
6494	503	35.24.14.1001	Blimbing	KELURAHAN	62264
6495	503	35.24.14.2002	Kandangsemangkon	DESA	62264
6496	503	35.24.14.2003	Paciran	DESA	62264
6497	503	35.24.14.2004	Sumurgayam	DESA	62264
6498	503	35.24.14.2005	Sendangagung	DESA	62264
6499	503	35.24.14.2006	Sendangduwur	DESA	62264
6500	503	35.24.14.2007	Tunggul	DESA	62264
6501	503	35.24.14.2008	Kranji	DESA	62264
6502	503	35.24.14.2009	Drajat	DESA	62264
6503	503	35.24.14.2010	Banjarwati	DESA	62264
6504	503	35.24.14.2011	Kemantren	DESA	62264
6505	503	35.24.14.2012	Sidokelar	DESA	62264
6506	503	35.24.14.2013	Tlogosadang	DESA	62264
6507	503	35.24.14.2014	Paloh	DESA	62264
6508	503	35.24.14.2015	Weru	DESA	62264
6509	503	35.24.14.2016	Sidokumpul	DESA	62264
6510	503	35.24.14.2017	Warulor	DESA	62264
6511	504	35.24.15.2001	Dadapan	DESA	62265
6512	504	35.24.15.2002	Tebluru	DESA	62265
6513	504	35.24.15.2003	Sugihan	DESA	62265
6514	504	35.24.15.2004	Tenggulun	DESA	62265
6515	504	35.24.15.2005	Payaman	DESA	62265
6516	504	35.24.15.2006	Solokuro	DESA	62265
6517	504	35.24.15.2007	Takerharjo	DESA	62265
6518	504	35.24.15.2008	Dagan	DESA	62265
6519	504	35.24.15.2009	Banyubang	DESA	62265
6520	504	35.24.15.2010	Bluri	DESA	62265
6521	505	35.24.16.2001	Sukobendu	DESA	62283
6522	505	35.24.16.2002	Tunggunjagir	DESA	62283
6523	505	35.24.16.2003	Sumberbendo	DESA	62283
6524	505	35.24.16.2004	Mantup	DESA	62283
6525	505	35.24.16.2005	Kedukbembem	DESA	62283
6526	505	35.24.16.2006	Sumberdadi	DESA	62283
6527	505	35.24.16.2007	Kedungsoko	DESA	62283
6528	505	35.24.16.2008	Tugu	DESA	62283
6529	505	35.24.16.2009	Sukosari	DESA	62283
6530	505	35.24.16.2010	Sumberagung	DESA	62283
6531	505	35.24.16.2011	Sidomulyo	DESA	62283
6532	505	35.24.16.2012	Mojosari	DESA	62283
6533	505	35.24.16.2013	Plabuhanrejo	DESA	62283
6534	505	35.24.16.2014	Sumberkerep	DESA	62283
6535	505	35.24.16.2015	Rumpuk	DESA	62283
6536	506	35.24.17.2001	Siwalanrejo	DESA	62253
6537	506	35.24.17.2002	Kebonsari	DESA	62253
6538	506	35.24.17.2003	Sukolilo	DESA	62253
6539	506	35.24.17.2004	Pajangan	DESA	62253
6540	506	35.24.17.2005	Kadungrembug	DESA	62253
6541	506	35.24.17.2006	Sumberagung	DESA	62253
6542	506	35.24.17.2007	Sukodadi	DESA	62253
6543	506	35.24.17.2008	Sumberaji	DESA	62253
6544	506	35.24.17.2009	Menongo	DESA	62253
6545	506	35.24.17.2010	Madulegi	DESA	62253
6546	506	35.24.17.2011	Banjarejo	DESA	62253
6547	506	35.24.17.2012	Plumpang	DESA	62253
6548	506	35.24.17.2013	Bandungsari	DESA	62253
6549	506	35.24.17.2014	Sidogembul	DESA	62253
6550	506	35.24.17.2015	Balongtawun	DESA	62253
6551	506	35.24.17.2016	Gedangan	DESA	62253
6552	506	35.24.17.2017	Tlogorejo	DESA	62253
6553	506	35.24.17.2018	Baturono	DESA	62253
6554	506	35.24.17.2019	Surabayan	DESA	62253
6555	506	35.24.17.2020	Sugihrejo	DESA	62253
6556	507	35.24.18.2001	Bantengputih	DESA	62254
6557	507	35.24.18.2002	Karangrejo	DESA	62254
6558	507	35.24.18.2003	Latukan	DESA	62254
6559	507	35.24.18.2004	Guci	DESA	62254
6560	507	35.24.18.2005	Kaligerman	DESA	62254
6561	507	35.24.18.2006	Sungelebak	DESA	62254
6562	507	35.24.18.2007	Prijekngablak	DESA	62254
6563	507	35.24.18.2008	Tracal	DESA	62254
6564	507	35.24.18.2009	Sonoadi	DESA	62254
6565	507	35.24.18.2010	Kalanganyar	DESA	62254
6566	507	35.24.18.2011	Banjarmadu	DESA	62254
6567	507	35.24.18.2012	Kendalkemlagi	DESA	62254
6568	507	35.24.18.2013	Kawistolegi	DESA	62254
6569	507	35.24.18.2014	Jagran	DESA	62254
6570	507	35.24.18.2015	Karangwungu	DESA	62254
6571	507	35.24.18.2016	Sumberwudi	DESA	62254
6572	507	35.24.18.2017	Karanggeneng	DESA	62254
6573	507	35.24.18.2018	Mertani	DESA	62254
6574	508	35.24.19.2001	Tlogoagung	DESA	62282
6575	508	35.24.19.2002	Kedungmegarih	DESA	62282
6576	508	35.24.19.2003	Sidomukti	DESA	62282
6577	508	35.24.19.2004	Sukosongo	DESA	62282
6578	508	35.24.19.2005	Kaliwates	DESA	62282
6579	508	35.24.19.2006	Kedungasri	DESA	62282
6580	508	35.24.19.2007	Doyomulyo	DESA	62282
6581	508	35.24.19.2008	Kembangbahu	DESA	62282
6582	508	35.24.19.2009	Maor	DESA	62282
6583	508	35.24.19.2010	Moronyamplung	DESA	62282
6584	508	35.24.19.2011	Mangkujajar	DESA	62282
6585	508	35.24.19.2012	Puter	DESA	62282
6586	508	35.24.19.2013	Pelang	DESA	62282
6587	508	35.24.19.2014	Dumpiagung	DESA	62282
6588	508	35.24.19.2015	Randubener	DESA	62282
6589	508	35.24.19.2016	Lopang	DESA	62282
6590	508	35.24.19.2017	Gintungan	DESA	62282
6591	508	35.24.19.2018	Katemas	DESA	62282
6592	509	35.24.20.2001	Pucangro	DESA	62255
6593	509	35.24.20.2002	Pucangtelu	DESA	62255
6594	509	35.24.20.2003	Somosari	DESA	62255
6595	509	35.24.20.2004	Jelakcatur	DESA	62255
6596	509	35.24.20.2005	Mungli	DESA	62255
6597	509	35.24.20.2006	Pengangsalan	DESA	62255
6598	509	35.24.20.2007	Dibee	DESA	62255
6599	509	35.24.20.2008	Butungan	DESA	62255
6600	509	35.24.20.2009	Lukrejo	DESA	62255
6601	509	35.24.20.2010	Tiwet	DESA	62255
6602	509	35.24.20.2011	Blajo	DESA	62255
6603	509	35.24.20.2012	Kalitengah	DESA	62255
6604	509	35.24.20.2013	Gambuhan	DESA	62255
6605	509	35.24.20.2014	Cluring	DESA	62255
6606	509	35.24.20.2015	Bojoasri	DESA	62255
6607	509	35.24.20.2016	Kediren	DESA	62255
6608	509	35.24.20.2017	Kuluran	DESA	62255
6609	509	35.24.20.2018	Canditunggal	DESA	62255
6610	509	35.24.20.2019	Sugihwaras	DESA	62255
6611	509	35.24.20.2020	Tunjungmekar	DESA	62255
6612	510	35.24.21.2001	Geger	DESA	62252
6613	510	35.24.21.2002	Badurame	DESA	62252
6614	510	35.24.21.2003	Karangwedoro	DESA	62252
6615	510	35.24.21.2004	Wangunrejo	DESA	62252
6616	510	35.24.21.2005	Putatkumpul	DESA	62252
6617	510	35.24.21.2006	Keben	DESA	62252
6618	510	35.24.21.2007	Sukoanyar	DESA	62252
6619	510	35.24.21.2008	Kemlagigede	DESA	62252
6620	510	35.24.21.2009	Turi	DESA	62252
6621	510	35.24.21.2010	Kemlagilor	DESA	62252
6622	510	35.24.21.2011	Sukorejo	DESA	62252
6623	510	35.24.21.2012	Tawangrejo	DESA	62252
6624	510	35.24.21.2013	Bambang	DESA	62252
6625	510	35.24.21.2014	Pomahanjanggan	DESA	62252
6626	510	35.24.21.2015	Tambakploso	DESA	62252
6627	510	35.24.21.2016	Balun	DESA	62252
6628	510	35.24.21.2017	Ngujungrejo	DESA	62252
6629	510	35.24.21.2018	Kepudibener	DESA	62252
6630	510	35.24.21.2019	Gedungboyountung	DESA	62252
6631	511	35.24.22.1012	Sukorejo	KELURAHAN	62215
6632	511	35.24.22.1013	Sukomulyo	KELURAHAN	62216
6633	511	35.24.22.1014	Sidoharjo	KELURAHAN	62217
6634	511	35.24.22.1015	Tumenggungan	KELURAHAN	62214
6635	511	35.24.22.1017	Sidokumpul	KELURAHAN	62213
6636	511	35.24.22.1018	Tlogoanyar	KELURAHAN	62218
6637	511	35.24.22.1019	Jetis	KELURAHAN	62211
6638	511	35.24.22.1020	Banjarmendalan	KELURAHAN	62212
6639	511	35.24.22.2001	Rancangkencono	DESA	62218
6640	511	35.24.22.2002	Karanglangit	DESA	62218
6641	511	35.24.22.2003	Pangkatrejo	DESA	62218
6642	511	35.24.22.2004	Kebet	DESA	62218
6643	511	35.24.22.2005	Sendangrejo	DESA	62218
6644	511	35.24.22.2006	Sumberjo	DESA	62218
6645	511	35.24.22.2007	Tanjung	DESA	62218
6646	511	35.24.22.2008	Plosowahyu	DESA	62218
6647	511	35.24.22.2009	Wajik	DESA	62218
6648	511	35.24.22.2010	Kramat	DESA	62218
6649	511	35.24.22.2011	Made	DESA	62218
6650	511	35.24.22.2016	Sidomukti	DESA	62218
6651	512	35.24.23.2001	Wonokromo	DESA	62280
6652	512	35.24.23.2002	Soko	DESA	62280
6653	512	35.24.23.2003	Guminingrejo	DESA	62280
6654	512	35.24.23.2004	Bakalanpule	DESA	62280
6655	512	35.24.23.2005	Takeranklating	DESA	62280
6656	512	35.24.23.2006	Kelorarum	DESA	62280
6657	512	35.24.23.2007	Jotosanur	DESA	62280
6658	512	35.24.23.2008	Pengumbulanadi	DESA	62280
6659	512	35.24.23.2009	Jatirejo	DESA	62280
6660	512	35.24.23.2010	Dukuhagung	DESA	62280
6661	512	35.24.23.2011	Tambakrigadung	DESA	62280
6662	512	35.24.23.2012	Botoputih	DESA	62280
6663	512	35.24.23.2013	Balongwangi	DESA	62280
6664	513	35.24.24.2001	Waruk	DESA	62293
6665	513	35.24.24.2002	Sukorejo	DESA	62293
6666	513	35.24.24.2003	Karanganom	DESA	62293
6667	513	35.24.24.2004	Somowinangun	DESA	62293
6668	513	35.24.24.2005	Ketapangtelu	DESA	62293
6669	513	35.24.24.2006	Mayong	DESA	62293
6670	513	35.24.24.2007	Palangan	DESA	62293
6671	513	35.24.24.2008	Blawi	DESA	62293
6672	513	35.24.24.2009	Banjarejo	DESA	62293
6673	513	35.24.24.2010	Putatbangah	DESA	62293
6674	513	35.24.24.2011	Banyuurip	DESA	62293
6675	513	35.24.24.2012	Pendowolimo	DESA	62293
6676	513	35.24.24.2013	Baranggayam	DESA	62293
6677	513	35.24.24.2014	Watangpanjang	DESA	62293
6678	513	35.24.24.2015	Sambopinggir	DESA	62293
6679	513	35.24.24.2016	Priyoso	DESA	62293
6680	513	35.24.24.2017	Windu	DESA	62293
6681	513	35.24.24.2018	Bogobabadan	DESA	62293
6682	513	35.24.24.2019	Gawerejo	DESA	62293
6683	513	35.24.24.2020	Kuro	DESA	62293
6684	513	35.24.24.2021	Karangbinangun	DESA	62293
6685	514	35.24.25.2001	Sidorejo	DESA	62291
6686	514	35.24.25.2002	Dlanggu	DESA	62291
6687	514	35.24.25.2003	Laladan	DESA	62291
6688	514	35.24.25.2004	Deketkulon	DESA	62291
6689	514	35.24.25.2005	Deketwetan	DESA	62291
6690	514	35.24.25.2006	Sugihwaras	DESA	62291
6691	514	35.24.25.2007	Dinoyo	DESA	62291
6692	514	35.24.25.2008	Sidomulyo	DESA	62291
6693	514	35.24.25.2009	Rejosari	DESA	62291
6694	514	35.24.25.2010	Pandanpancur	DESA	62291
6695	514	35.24.25.2011	Sidobinangun	DESA	62291
6696	514	35.24.25.2012	Babatagung	DESA	62291
6697	514	35.24.25.2013	Tukkerto	DESA	62291
6698	514	35.24.25.2014	Weduni	DESA	62291
6699	514	35.24.25.2015	Rejotengah	DESA	62291
6700	514	35.24.25.2016	Srirande	DESA	62291
6701	514	35.24.25.2017	Plosobuden	DESA	62291
6702	515	35.24.26.2001	Soko	DESA	62292
6703	515	35.24.26.2002	Morocalan	DESA	62292
6704	515	35.24.26.2003	Gempolpendowo	DESA	62292
6705	515	35.24.26.2004	Pasi	DESA	62292
6706	515	35.24.26.2005	Rayunggumuk	DESA	62292
6707	515	35.24.26.2006	Menganti	DESA	62292
6708	515	35.24.26.2007	Margoanyar	DESA	62292
6709	515	35.24.26.2008	Began	DESA	62292
6710	515	35.24.26.2009	Mendogo	DESA	62292
6711	515	35.24.26.2010	Kentong	DESA	62292
6712	515	35.24.26.2011	Sudangan	DESA	62292
6713	515	35.24.26.2012	Medang	DESA	62292
6714	515	35.24.26.2013	Duduklor	DESA	62292
6715	515	35.24.26.2014	Glagah	DESA	62292
6716	515	35.24.26.2015	Wangen	DESA	62292
6717	515	35.24.26.2016	Tanggungprigel	DESA	62292
6718	515	35.24.26.2017	Karangagung	DESA	62292
6719	515	35.24.26.2018	Bangkok	DESA	62292
6720	515	35.24.26.2019	Jatirenggo	DESA	62292
6721	515	35.24.26.2020	Bapuhbaru	DESA	62292
6722	515	35.24.26.2021	Bapuhbandung	DESA	62292
6723	515	35.24.26.2022	Meluntur	DESA	62292
6724	515	35.24.26.2023	Konang	DESA	62292
6725	515	35.24.26.2024	Dukuhtunggal	DESA	62292
6726	515	35.24.26.2025	Panggang	DESA	62292
6727	515	35.24.26.2026	Wonorejo	DESA	62292
6728	515	35.24.26.2027	Wedoro	DESA	62292
6729	515	35.24.26.2028	Karangturi	DESA	62292
6730	515	35.24.26.2029	Meluwur	DESA	62292
6731	516	35.24.27.2001	Kedungkumpul	DESA	62281
6732	516	35.24.27.2002	Dermolemahbang	DESA	62281
6733	516	35.24.27.2003	Simbatan	DESA	62281
6734	516	35.24.27.2004	Sumberjo	DESA	62281
6735	516	35.24.27.2005	Canggah	DESA	62281
6736	516	35.24.27.2006	Beru	DESA	62281
6737	516	35.24.27.2007	Tambakmenjangan	DESA	62281
6738	516	35.24.27.2008	Gempoltukmloko	DESA	62281
6739	516	35.24.27.2009	Sarirejo	DESA	62281
6740	517	35.25.01.2001	Sawo	DESA	61155
6741	517	35.25.01.2002	Karangcangkring	DESA	61155
6742	517	35.25.01.2003	Gedongkedo'an	DESA	61155
6743	517	35.25.01.2004	Bulangan	DESA	61155
6744	517	35.25.01.2005	Wonokerto	DESA	61155
6745	517	35.25.01.2006	Bangeran	DESA	61155
6746	517	35.25.01.2007	Lowayu	DESA	61155
6747	517	35.25.01.2008	Petiyin Tunggal	DESA	61155
6748	517	35.25.01.2009	Tirem Enggal	DESA	61155
6749	517	35.25.01.2010	Tebuwung	DESA	61155
6750	517	35.25.01.2011	Dukuh Kembar	DESA	61155
6751	517	35.25.01.2012	Madumulyorejo	DESA	61155
6752	517	35.25.01.2013	Mentaras	DESA	61155
6753	517	35.25.01.2014	Baron	DESA	61155
6754	517	35.25.01.2015	Jrebeng	DESA	61155
6755	517	35.25.01.2016	Mojopetung	DESA	61155
6756	517	35.25.01.2017	Sekargadung	DESA	61155
6757	517	35.25.01.2018	Ima'an	DESA	61155
6758	517	35.25.01.2019	Babakbawo	DESA	61155
6759	517	35.25.01.2020	Babaksari	DESA	61155
6760	517	35.25.01.2021	Sambogunung	DESA	61155
6761	517	35.25.01.2022	Sembungan Kidul	DESA	61155
6762	517	35.25.01.2023	Sembunganyar	DESA	61155
6763	517	35.25.01.2024	Kalirejo	DESA	61155
6764	517	35.25.01.2025	Padang Bandung	DESA	61155
6765	517	35.25.01.2026	Dukunanyar	DESA	61155
6766	518	35.25.02.2001	Jombangdelik	DESA	61173
6767	518	35.25.02.2002	Brangkal	DESA	61173
6768	518	35.25.02.2003	Ngampel	DESA	61173
6769	518	35.25.02.2004	Bandungsekaran	DESA	61173
6770	518	35.25.02.2005	Babatan	DESA	61173
6771	518	35.25.02.2006	Tanahlandean	DESA	61173
6772	518	35.25.02.2007	Kedungsumber	DESA	61173
6773	518	35.25.02.2008	Wonorejo	DESA	61173
6774	518	35.25.02.2009	Dapet	DESA	61173
6775	518	35.25.02.2010	Dohoagung	DESA	61173
6776	518	35.25.02.2011	Mojogede	DESA	61173
6777	518	35.25.02.2012	Tenggor	DESA	61173
6778	518	35.25.02.2013	Wahas	DESA	61173
6779	518	35.25.02.2014	Kedungpring	DESA	61173
6780	518	35.25.02.2015	Sekarputih	DESA	61173
6781	518	35.25.02.2016	Pinggir	DESA	61173
6782	518	35.25.02.2017	Karangsemanding	DESA	61173
6783	518	35.25.02.2018	Pacuh	DESA	61173
6784	518	35.25.02.2019	Balongpanggang	DESA	61173
6785	518	35.25.02.2020	Wotansari	DESA	61173
6786	518	35.25.02.2021	Pucung	DESA	61173
6787	518	35.25.02.2022	Klotok	DESA	61173
6788	518	35.25.02.2023	Ngasin	DESA	61173
6789	518	35.25.02.2024	Banjaragung	DESA	61173
6790	518	35.25.02.2025	Ganggang	DESA	61173
6791	519	35.25.03.2001	Pantenan	DESA	61156
6792	519	35.25.03.2002	Sumurber	DESA	61156
6793	519	35.25.03.2003	Siwalan	DESA	61156
6794	519	35.25.03.2004	Ketanen	DESA	61156
6795	519	35.25.03.2005	Banyutengah	DESA	61156
6796	519	35.25.03.2006	Serah	DESA	61156
6797	519	35.25.03.2007	Surowiti	DESA	61156
6798	519	35.25.03.2008	Prupuh	DESA	61156
6799	519	35.25.03.2009	Campurejo	DESA	61156
6800	519	35.25.03.2010	Sukodono	DESA	61156
6801	519	35.25.03.2011	Dalegan	DESA	61156
6802	519	35.25.03.2012	Petung	DESA	61156
6803	519	35.25.03.2013	Wotan	DESA	61156
6804	519	35.25.03.2014	Doudo	DESA	61156
6805	520	35.25.04.2001	Karangankidul	DESA	61172
6806	520	35.25.04.2002	Sedapur Klagen	DESA	61172
6807	520	35.25.04.2003	Deliksumber	DESA	61172
6808	520	35.25.04.2004	Lundo	DESA	61172
6809	520	35.25.04.2005	Kalipadang	DESA	61172
6810	520	35.25.04.2006	Kedungrukem	DESA	61172
6811	520	35.25.04.2007	Balungtunjung	DESA	61172
6812	520	35.25.04.2008	Munggugebang	DESA	61172
6813	520	35.25.04.2009	Balongmojo	DESA	61172
6814	520	35.25.04.2010	Bulangkulon	DESA	61172
6815	520	35.25.04.2011	Banter	DESA	61172
6816	520	35.25.04.2012	Sirnoboyo	DESA	61172
6817	520	35.25.04.2013	Munggugianti	DESA	61172
6818	520	35.25.04.2014	Klampok	DESA	61172
6819	520	35.25.04.2015	Metatu	DESA	61172
6820	520	35.25.04.2016	Bengkelolor	DESA	61172
6821	520	35.25.04.2017	Gurangploso	DESA	61172
6822	520	35.25.04.2018	Kedungsekar	DESA	61172
6823	520	35.25.04.2019	Dermo	DESA	61172
6824	520	35.25.04.2020	Jogodalu	DESA	61172
6825	520	35.25.04.2021	Jatirembe	DESA	61172
6826	520	35.25.04.2022	Bulurejo	DESA	61172
6827	520	35.25.04.2023	Punduttrate	DESA	61172
6828	521	35.25.05.2001	Panjunan	DESA	61162
6829	521	35.25.05.2002	Kandangan	DESA	61162
6830	521	35.25.05.2003	Pandanan	DESA	61162
6831	521	35.25.05.2004	Tumapel	DESA	61162
6832	521	35.25.05.2005	Tambakrejo	DESA	61162
6833	521	35.25.05.2006	Glanggang	DESA	61162
6834	521	35.25.05.2007	Palebon	DESA	61162
6835	521	35.25.05.2008	Setrohadi	DESA	61162
6836	521	35.25.05.2009	Bendungan	DESA	61162
6837	521	35.25.05.2010	Sumengko	DESA	61162
6838	521	35.25.05.2011	Wadak Lor	DESA	61162
6839	521	35.25.05.2012	Wadak Kidul	DESA	61162
6840	521	35.25.05.2013	Petisbenem	DESA	61162
6841	521	35.25.05.2014	Duduksampeyan	DESA	61162
6842	521	35.25.05.2015	Gredek	DESA	61162
6843	521	35.25.05.2016	Kramat	DESA	61162
6844	521	35.25.05.2017	Sumari	DESA	61162
6845	521	35.25.05.2018	Samirplapan	DESA	61162
6846	521	35.25.05.2019	Kawistowindu	DESA	61162
6847	521	35.25.05.2020	Kemudi	DESA	61162
6848	521	35.25.05.2021	Tebaloan	DESA	61162
6849	521	35.25.05.2022	Tirem	DESA	61162
6850	521	35.25.05.2023	Ambeng-ambeng Watangrejo	DESA	61162
6851	522	35.25.06.2001	Kepuhklagen	DESA	61176
6852	522	35.25.06.2002	Sumbergede	DESA	61176
6853	522	35.25.06.2003	Mondoluku	DESA	61176
6854	522	35.25.06.2004	Kedunganyar	DESA	61176
6855	522	35.25.06.2005	Sumberwaru	DESA	61176
6856	522	35.25.06.2006	Kesambenkulon	DESA	61176
6857	522	35.25.06.2007	Sumberame	DESA	61176
6858	522	35.25.06.2008	Sembung	DESA	61176
6859	522	35.25.06.2009	Sooko	DESA	61176
6860	522	35.25.06.2010	Wringinanom	DESA	61176
6861	522	35.25.06.2011	Pedagangan	DESA	61176
6862	522	35.25.06.2012	Lebanisuko	DESA	61176
6863	522	35.25.06.2013	Lebaniwaras	DESA	61176
6864	522	35.25.06.2014	Watestanjung	DESA	61176
6865	522	35.25.06.2015	Sumengko	DESA	61176
6866	522	35.25.06.2016	Pasinanlemahputih	DESA	61176
6867	523	35.25.07.2001	Pangkahkulon	DESA	61154
6868	523	35.25.07.2002	Cangaan	DESA	61154
6869	523	35.25.07.2003	Ngemboh	DESA	61154
6870	523	35.25.07.2004	Sekapuk	DESA	61154
6871	523	35.25.07.2005	Gosari	DESA	61154
6872	523	35.25.07.2006	Banyuurip	DESA	61154
6873	523	35.25.07.2007	Kebonagung	DESA	61154
6874	523	35.25.07.2008	Pangkahwetan	DESA	61154
6875	523	35.25.07.2009	Bolo	DESA	61154
6876	523	35.25.07.2010	Glatik	DESA	61154
6877	523	35.25.07.2011	Karangrejo	DESA	61154
6878	523	35.25.07.2012	Ketapanglor	DESA	61154
6879	523	35.25.07.2013	Tanjangawan	DESA	61154
6880	524	35.25.08.2001	Mojowuku	DESA	61175
6881	524	35.25.08.2002	Glindah	DESA	61175
6882	524	35.25.08.2003	Sidoraharjo	DESA	61175
6883	524	35.25.08.2004	Tulung	DESA	61175
6884	524	35.25.08.2005	Cermen	DESA	61175
6885	524	35.25.08.2006	Lampah	DESA	61175
6886	524	35.25.08.2007	Slempit	DESA	61175
6887	524	35.25.08.2008	Turirejo	DESA	61175
6888	524	35.25.08.2009	Belahanrejo	DESA	61175
6889	524	35.25.08.2010	Menunggal	DESA	61175
6890	524	35.25.08.2011	Tanjung	DESA	61175
6891	524	35.25.08.2012	Katimoho	DESA	61175
6892	524	35.25.08.2013	Banyuurip	DESA	61175
6893	524	35.25.08.2014	Kedamean	DESA	61175
6894	524	35.25.08.2015	Ngepung	DESA	61175
6895	525	35.25.09.2001	Sukorejo	DESA	61153
6896	525	35.25.09.2002	Gedangan	DESA	61153
6897	525	35.25.09.2003	Wadeng	DESA	61153
6898	525	35.25.09.2004	Lasem	DESA	61153
6899	525	35.25.09.2005	Kertosono	DESA	61153
6900	525	35.25.09.2006	Sambipondok	DESA	61153
6901	525	35.25.09.2007	Raci Kulon	DESA	61153
6902	525	35.25.09.2008	Golokan	DESA	61153
6903	525	35.25.09.2009	Raci Tengah	DESA	61153
6904	525	35.25.09.2010	Purwodadi	DESA	61153
6905	525	35.25.09.2011	Sidomulyo	DESA	61153
6906	525	35.25.09.2012	Srowo	DESA	61153
6907	525	35.25.09.2013	Kauman	DESA	61153
6908	525	35.25.09.2014	Bunderan	DESA	61153
6909	525	35.25.09.2015	Asempapak	DESA	61153
6910	525	35.25.09.2016	Mriyunan	DESA	61153
6911	525	35.25.09.2017	Mojoasem	DESA	61153
6912	525	35.25.09.2018	Sedagaran	DESA	61153
6913	525	35.25.09.2019	Ngawen	DESA	61153
6914	525	35.25.09.2020	Pengulu	DESA	61153
6915	525	35.25.09.2021	Randuboto	DESA	61153
6916	526	35.25.10.2001	Tanggulrejo	DESA	61151
6917	526	35.25.10.2002	Morobakung	DESA	61151
6918	526	35.25.10.2003	Pejangganan	DESA	61151
6919	526	35.25.10.2004	Gumeno	DESA	61151
6920	526	35.25.10.2005	Sumberejo	DESA	61151
6921	526	35.25.10.2006	Ngampel	DESA	61151
6922	526	35.25.10.2007	Betoyokauman	DESA	61151
6923	526	35.25.10.2008	Sembayat	DESA	61151
6924	526	35.25.10.2009	Betoyoguci	DESA	61151
6925	526	35.25.10.2010	Leran	DESA	61151
6926	526	35.25.10.2011	Tebalo	DESA	61151
6927	526	35.25.10.2012	Karangrejo	DESA	61151
6928	526	35.25.10.2013	Banyuwangi	DESA	61151
6929	526	35.25.10.2014	Manyarejo	DESA	61151
6930	526	35.25.10.2015	Manyar Sidomukti	DESA	61151
6931	526	35.25.10.2016	Manyar Sidorukun	DESA	61151
6932	526	35.25.10.2017	Banjarsari	DESA	61151
6933	526	35.25.10.2018	Suci	DESA	61151
6934	526	35.25.10.2019	Paganden	DESA	61151
6935	526	35.25.10.2020	Pongangan	DESA	61151
6936	526	35.25.10.2021	Sukomulyo	DESA	61151
6937	526	35.25.10.2022	Yosowilangun	DESA	61151
6938	526	35.25.10.2023	Roomo	DESA	61151
6939	527	35.25.11.2001	Dadapkuning	DESA	61171
6940	527	35.25.11.2002	Lengkong	DESA	61171
6941	527	35.25.11.2003	Kandangan	DESA	61171
6942	527	35.25.11.2004	Dooro	DESA	61171
6943	527	35.25.11.2005	Dampaan	DESA	61171
6944	527	35.25.11.2006	Ngembung	DESA	61171
6945	527	35.25.11.2007	Sukoanyar	DESA	61171
6946	527	35.25.11.2008	Gedangkulud	DESA	61171
6947	527	35.25.11.2009	Wedani	DESA	61171
6948	527	35.25.11.2010	Dungus	DESA	61171
6949	527	35.25.11.2011	Guranganyar	DESA	61171
6950	527	35.25.11.2012	Kambingan	DESA	61171
6951	527	35.25.11.2013	Morowudi	DESA	61171
6952	527	35.25.11.2014	Betiting	DESA	61171
6953	527	35.25.11.2015	Ngabetan	DESA	61171
6954	527	35.25.11.2016	Padeg	DESA	61171
6955	527	35.25.11.2017	Iker-iker Geger	DESA	61171
6956	527	35.25.11.2018	Semampir	DESA	61171
6957	527	35.25.11.2019	Cagakagung	DESA	61171
6958	527	35.25.11.2020	Cerme Kidul	DESA	61171
6959	527	35.25.11.2021	Cerme Lor	DESA	61171
6960	527	35.25.11.2022	Pandu	DESA	61171
6961	527	35.25.11.2023	Banjarsari	DESA	61171
6962	527	35.25.11.2024	Tambakberas	DESA	61171
6963	527	35.25.11.2025	Jono	DESA	61171
6964	528	35.25.12.2001	Sidomukti	DESA	61152
6965	528	35.25.12.2002	Mojopurogede	DESA	61152
6966	528	35.25.12.2003	Mojopurowetan	DESA	61152
6967	528	35.25.12.2004	Melirang	DESA	61152
6968	528	35.25.12.2005	Sidorejo	DESA	61152
6969	528	35.25.12.2006	Raciwetan	DESA	61152
6970	528	35.25.12.2007	Masangan	DESA	61152
6971	528	35.25.12.2008	Sidokumpul	DESA	61152
6972	528	35.25.12.2009	Pegundan	DESA	61152
6973	528	35.25.12.2010	Sukowati	DESA	61152
6974	528	35.25.12.2011	Abar-abir	DESA	61152
6975	528	35.25.12.2012	Bungah	DESA	61152
6976	528	35.25.12.2013	Kemangi	DESA	61152
6977	528	35.25.12.2014	Kisik	DESA	61152
6978	528	35.25.12.2015	Gumeng	DESA	61152
6979	528	35.25.12.2016	Sukorejo	DESA	61152
6980	528	35.25.12.2017	Indrodelik	DESA	61152
6981	528	35.25.12.2018	Bedanten	DESA	61152
6982	528	35.25.12.2019	Sungonlegowo	DESA	61152
6983	528	35.25.12.2020	Tanjung Widoro	DESA	61152
6984	528	35.25.12.2021	Watuagung	DESA	61152
6985	528	35.25.12.2022	Kramat	DESA	61152
6986	529	35.25.13.2001	Beton	DESA	61174
6987	529	35.25.13.2002	Pranti	DESA	61174
6988	529	35.25.13.2003	Gadingwatu	DESA	61174
6989	529	35.25.13.2004	Bringkang	DESA	61174
6990	529	35.25.13.2005	Boteng	DESA	61174
6991	529	35.25.13.2006	Putatlor	DESA	61174
6992	529	35.25.13.2007	Domas	DESA	61174
6993	529	35.25.13.2008	Mojotengah	DESA	61174
6994	529	35.25.13.2009	Boboh	DESA	61174
6995	529	35.25.13.2010	Sidojangkung	DESA	61174
6996	529	35.25.13.2011	Hendrosari	DESA	61174
6997	529	35.25.13.2012	Pelemwatu	DESA	61174
6998	529	35.25.13.2013	Menganti	DESA	61174
6999	529	35.25.13.2014	Hulaan	DESA	61174
7328	550	35.26.16.2003	Kolla	DESA	69166
7000	529	35.25.13.2015	Kepatihan	DESA	61174
7001	529	35.25.13.2016	Gempolkurung	DESA	61174
7002	529	35.25.13.2017	Drancang	DESA	61174
7003	529	35.25.13.2018	Sidowungu	DESA	61174
7004	529	35.25.13.2019	Randupadangan	DESA	61174
7005	529	35.25.13.2020	Setro	DESA	61174
7006	529	35.25.13.2021	Pengalangan	DESA	61174
7007	529	35.25.13.2022	Laban	DESA	61174
7008	530	35.25.14.1006	Gulomantung	KELURAHAN	61124
7009	530	35.25.14.1008	Sidomukti	KELURAHAN	61124
7010	530	35.25.14.1010	Kebomas	KELURAHAN	61121
7011	530	35.25.14.1011	Kawis Anyar	KELURAHAN	61121
7012	530	35.25.14.1012	Ngargosari	KELURAHAN	61124
7013	530	35.25.14.1014	Gending	KELURAHAN	61123
7014	530	35.25.14.1015	Sidomoro	KELURAHAN	61122
7015	530	35.25.14.1016	Tenggulunan	KELURAHAN	61124
7016	530	35.25.14.1017	Singosari	KELURAHAN	61122
7017	530	35.25.14.1019	Indro	KELURAHAN	61124
7018	530	35.25.14.2001	Dahanrejo	DESA	61124
7019	530	35.25.14.2002	Kembangan	DESA	61124
7020	530	35.25.14.2003	Kedayang	DESA	61124
7021	530	35.25.14.2004	Randuagung	DESA	61121
7022	530	35.25.14.2005	Klangonan	DESA	61124
7023	530	35.25.14.2007	Sukorejo	DESA	61124
7024	530	35.25.14.2009	Giri	DESA	61124
7025	530	35.25.14.2013	Segoromadu	DESA	61123
7026	530	35.25.14.2018	Karangkiring	DESA	61124
7027	530	35.25.14.2020	Prambangan	DESA	61124
7028	530	35.25.14.2021	Sekarkurung	DESA	61124
7029	531	35.25.15.2001	Karangandong	DESA	61177
7030	531	35.25.15.2002	Banjaran	DESA	61177
7031	531	35.25.15.2003	Krikilan	DESA	61177
7032	531	35.25.15.2004	Mojosari Rejo	DESA	61177
7033	531	35.25.15.2005	Tanjungan	DESA	61177
7034	531	35.25.15.2006	Anom	DESA	61177
7035	531	35.25.15.2007	Sumput	DESA	61177
7036	531	35.25.15.2008	Kesamben Wetan	DESA	61177
7037	531	35.25.15.2009	Randegansari	DESA	61177
7038	531	35.25.15.2010	Tenaru	DESA	61177
7039	531	35.25.15.2011	Driyorejo	DESA	61177
7040	531	35.25.15.2012	Petiken	DESA	61177
7041	531	35.25.15.2013	Cangkir	DESA	61177
7042	531	35.25.15.2014	Gadung	DESA	61177
7043	531	35.25.15.2015	Mulung	DESA	61177
7044	531	35.25.15.2016	Bambe	DESA	61177
7045	532	35.25.16.1001	Ngipik	KELURAHAN	61119
7046	532	35.25.16.1002	Tlogo Pojok	KELURAHAN	61118
7047	532	35.25.16.1003	Karang Turi	KELURAHAN	61118
7048	532	35.25.16.1004	Tlogo Patut	KELURAHAN	61111
7049	532	35.25.16.1005	Sukorame	KELURAHAN	61119
7050	532	35.25.16.1006	Lumpur	KELURAHAN	61117
7051	532	35.25.16.1007	Karang Poh	KELURAHAN	61116
7052	532	35.25.16.1008	Trate	KELURAHAN	61114
7053	532	35.25.16.1010	Sido Kumpul	KELURAHAN	61111
7054	532	35.25.16.1011	Bedilan	KELURAHAN	61114
7055	532	35.25.16.1012	Sukodono	KELURAHAN	61116
7056	532	35.25.16.1013	Kemuteran	KELURAHAN	61115
7057	532	35.25.16.1014	Pekelingan	KELURAHAN	61115
7058	532	35.25.16.1015	Kroman	KELURAHAN	61116
7059	532	35.25.16.1016	Kebungson	KELURAHAN	61115
7060	532	35.25.16.1017	Pekauman	KELURAHAN	61114
7061	532	35.25.16.2009	Tlogobendung	DESA	61113
7062	532	35.25.16.2018	Gapuro Sukolilo	DESA	61119
7063	532	35.25.16.2019	Pulopancikan	DESA	61113
7064	532	35.25.16.2020	Kramatinggil	DESA	61119
7065	532	35.25.16.2021	Sidorukun	DESA	61112
7066	533	35.25.17.2001	Dekatagung	DESA	61181
7067	533	35.25.17.2002	Kumalasa	DESA	61181
7068	533	35.25.17.2003	Suwari	DESA	61181
7069	533	35.25.17.2004	Pudakitbarat	DESA	61181
7070	533	35.25.17.2005	Pudakittimur	DESA	61181
7071	533	35.25.17.2006	Lebak	DESA	61181
7072	533	35.25.17.2007	Bululanjang	DESA	61181
7073	533	35.25.17.2008	Patarselamat	DESA	61181
7074	533	35.25.17.2009	Kotakusuma	DESA	61181
7075	533	35.25.17.2010	Sungaiteluk	DESA	61181
7076	533	35.25.17.2011	Gunungteguh	DESA	61181
7077	533	35.25.17.2012	Sawahmulya	DESA	61181
7078	533	35.25.17.2013	Sungairujing	DESA	61181
7079	533	35.25.17.2014	Balikterus	DESA	61181
7080	533	35.25.17.2015	Kebontelukdalam	DESA	61181
7081	533	35.25.17.2016	Sidogedungbatu	DESA	61181
7082	533	35.25.17.2017	Daun	DESA	61181
7083	534	35.25.18.2001	Gelam	DESA	61182
7084	534	35.25.18.2002	Sukaoneng	DESA	61182
7085	534	35.25.18.2003	Sukalela	DESA	61182
7086	534	35.25.18.2004	Pekalongan	DESA	61182
7087	534	35.25.18.2005	Tambak	DESA	61182
7088	534	35.25.18.2006	Telukjatidawang	DESA	61182
7089	534	35.25.18.2007	Klumpanggubug	DESA	61182
7090	534	35.25.18.2008	Grejeg	DESA	61182
7091	534	35.25.18.2009	Tanjungori	DESA	61182
7092	534	35.25.18.2010	Peromaan	DESA	61182
7093	534	35.25.18.2011	Diponggo	DESA	61182
7094	534	35.25.18.2012	Kepuhteluk	DESA	61182
7095	534	35.25.18.2013	Kepuhlegundi	DESA	61182
7096	535	35.26.01.1001	Mlajah	KELURAHAN	69116
7097	535	35.26.01.1002	Kemayoran	KELURAHAN	69116
7098	535	35.26.01.1003	Pangeranan	KELURAHAN	69115
7099	535	35.26.01.1004	Demangan	KELURAHAN	69115
7100	535	35.26.01.1005	Kraton	KELURAHAN	69119
7101	535	35.26.01.1006	Pejagan	KELURAHAN	69112
7102	535	35.26.01.1007	Bancaran	KELURAHAN	69112
7103	535	35.26.01.2008	Sembilangan	DESA	69118
7104	535	35.26.01.2009	Ujung Piring	DESA	69118
7105	535	35.26.01.2010	Kramat	DESA	69119
7106	535	35.26.01.2011	Martajasah	DESA	69119
7107	535	35.26.01.2012	Sabiyan	DESA	69113
7108	535	35.26.01.2013	Gebang	DESA	69114
7109	536	35.26.02.2001	Socah	DESA	69161
7110	536	35.26.02.2002	Keleyan	DESA	69161
7111	536	35.26.02.2003	Bilaporah	DESA	69161
7112	536	35.26.02.2004	Parseh	DESA	69161
7113	536	35.26.02.2005	Jaddih	DESA	69161
7114	536	35.26.02.2006	Buluh	DESA	69161
7115	536	35.26.02.2007	Junganyar	DESA	69161
7116	536	35.26.02.2008	Dakiring	DESA	69161
7117	536	35.26.02.2009	Petaonan	DESA	69161
7118	536	35.26.02.2010	Pernajuh	DESA	69161
7119	536	35.26.02.2011	Sanggra Agung	DESA	69161
7120	537	35.26.03.1005	Tunjung	KELURAHAN	69121
7121	537	35.26.03.2001	Burneh	DESA	69121
7122	537	35.26.03.2002	Langkap	DESA	69121
7123	537	35.26.03.2003	Banangkah	DESA	69121
7124	537	35.26.03.2004	Alaskembang	DESA	69121
7125	537	35.26.03.2006	Arok	DESA	69121
7126	537	35.26.03.2007	Kapor	DESA	69121
7127	537	35.26.03.2008	Sobih	DESA	69121
7128	537	35.26.03.2009	Pangolangan	DESA	69121
7129	537	35.26.03.2010	Binoh	DESA	69121
7130	537	35.26.03.2011	Perreng	DESA	69121
7131	537	35.26.03.2012	Jambuh	DESA	69121
7132	538	35.26.04.2001	Kamal	DESA	69162
7133	538	35.26.04.2002	Banyuajuh	DESA	69162
7134	538	35.26.04.2003	Gili Barat	DESA	69162
7135	538	35.26.04.2004	Gili Timur	DESA	69162
7136	538	35.26.04.2005	Gili Anyar	DESA	69162
7137	538	35.26.04.2006	Telang	DESA	69162
7138	538	35.26.04.2007	Pendabah	DESA	69162
7139	538	35.26.04.2008	Tajungan	DESA	69162
7140	538	35.26.04.2009	Kebun	DESA	69162
7141	538	35.26.04.2010	Tanjung Jati	DESA	69162
7142	539	35.26.05.2001	Arosbaya	DESA	69151
7143	539	35.26.05.2002	Tengket	DESA	69151
7144	539	35.26.05.2003	Lajing	DESA	69151
7145	539	35.26.05.2004	Balung	DESA	69151
7146	539	35.26.05.2005	Glagga	DESA	69151
7147	539	35.26.05.2006	Pandan Lanjang	DESA	69151
7148	539	35.26.05.2007	Batonaong	DESA	69151
7149	539	35.26.05.2008	Ombul	DESA	69151
7150	539	35.26.05.2009	Karang Duwak	DESA	69151
7151	539	35.26.05.2010	Berbeluk	DESA	69151
7152	539	35.26.05.2011	Buduran	DESA	69151
7153	539	35.26.05.2012	Tambegan	DESA	69151
7154	539	35.26.05.2013	Cendagah	DESA	69151
7155	539	35.26.05.2014	Mangkon	DESA	69151
7156	539	35.26.05.2015	Karang Pao	DESA	69151
7157	539	35.26.05.2016	Makam Agung	DESA	69151
7158	539	35.26.05.2017	Dlemer	DESA	69151
7159	539	35.26.05.2018	Plakaran	DESA	69151
7160	540	35.26.06.2001	Kombangan	DESA	69152
7161	540	35.26.06.2002	Banyoneng Laok	DESA	69152
7162	540	35.26.06.2003	Katol Barat	DESA	69152
7163	540	35.26.06.2004	Dabung	DESA	69152
7164	540	35.26.06.2005	Lerpak	DESA	69152
7165	540	35.26.06.2006	Geger	DESA	69152
7166	540	35.26.06.2007	Togubang	DESA	69152
7167	540	35.26.06.2008	Batobella	DESA	69152
7168	540	35.26.06.2009	Kampak	DESA	69152
7169	540	35.26.06.2010	Campor	DESA	69152
7170	540	35.26.06.2011	Kompol	DESA	69152
7171	540	35.26.06.2012	Tegar Priyah	DESA	69152
7172	540	35.26.06.2013	Banyoneng Dajah	DESA	69152
7173	541	35.26.07.2001	Klampis Barat	DESA	69153
7174	541	35.26.07.2002	Bulukagung	DESA	69153
7175	541	35.26.07.2003	Mrandung	DESA	69153
7176	541	35.26.07.2004	Tobaddung	DESA	69153
7177	541	35.26.07.2005	Tolbuk	DESA	69153
7178	541	35.26.07.2006	Moarah	DESA	69153
7179	541	35.26.07.2007	Ra'as	DESA	69153
7180	541	35.26.07.2008	Polongan	DESA	69153
7181	541	35.26.07.2009	Karang Asem	DESA	69153
7182	541	35.26.07.2010	Trogan	DESA	69153
7183	541	35.26.07.2011	Bulung	DESA	69153
7184	541	35.26.07.2012	Banteyan	DESA	69153
7185	541	35.26.07.2013	Bragang	DESA	69153
7186	541	35.26.07.2014	Lergunong	DESA	69153
7187	541	35.26.07.2015	Panyaksagan	DESA	69153
7188	541	35.26.07.2016	Manonggal	DESA	69153
7189	541	35.26.07.2017	Bator	DESA	69153
7190	541	35.26.07.2018	Klampis Timur	DESA	69153
7191	541	35.26.07.2019	Tenggun Dajah	DESA	69153
7192	541	35.26.07.2020	Larangan Sorjan	DESA	69153
7193	541	35.26.07.2021	Larangan Glintong	DESA	69153
7194	541	35.26.07.2022	Ko'ol	DESA	69153
7195	542	35.26.08.2001	Sepulu	DESA	69154
7196	542	35.26.08.2002	Maneron	DESA	69154
7197	542	35.26.08.2003	Gangseyan	DESA	69154
7198	542	35.26.08.2004	Klapayan	DESA	69154
7199	542	35.26.08.2005	Bangsereh	DESA	69154
7200	542	35.26.08.2006	Kelbung	DESA	69154
7201	542	35.26.08.2007	Saplasah	DESA	69154
7202	542	35.26.08.2008	Genelap	DESA	69154
7203	542	35.26.08.2009	Klabetan	DESA	69154
7204	542	35.26.08.2010	Banyior	DESA	69154
7205	542	35.26.08.2011	Prancak	DESA	69154
7206	542	35.26.08.2012	Labuhan	DESA	69154
7207	542	35.26.08.2013	Tanagura Barat	DESA	69154
7208	542	35.26.08.2014	Lembung Paseser	DESA	69154
7209	542	35.26.08.2015	Tanagura Timur	DESA	69154
7210	543	35.26.09.2001	Paseseh	DESA	69156
7211	543	35.26.09.2002	Bumi Anyar	DESA	69156
7212	543	35.26.09.2003	Tambak Pocok	DESA	69156
7213	543	35.26.09.2004	Larangan Timur	DESA	69156
7214	543	35.26.09.2005	Bungkeng	DESA	69156
7215	543	35.26.09.2006	Bandang Dajah	DESA	69156
7216	543	35.26.09.2007	Tagungguh	DESA	69156
7217	543	35.26.09.2008	Planggiran	DESA	69156
7218	543	35.26.09.2009	Aeng Taber	DESA	69156
7219	543	35.26.09.2010	Banyusangka	DESA	69156
7220	543	35.26.09.2011	Tlangoh	DESA	69156
7221	543	35.26.09.2012	Macajah	DESA	69156
7222	543	35.26.09.2013	Tanjung Bumi	DESA	69156
7223	543	35.26.09.2014	Telaga Biru	DESA	69156
7224	544	35.26.10.2001	Dupok	DESA	69155
7225	544	35.26.10.2002	Bandasoleh	DESA	69155
7226	544	35.26.10.2003	Batokorogan	DESA	69155
7227	544	35.26.10.2004	Tramok	DESA	69155
7228	544	35.26.10.2005	Katol Timur	DESA	69155
7229	544	35.26.10.2006	Lembung Gunong	DESA	69155
7230	544	35.26.10.2007	Ampara'an	DESA	69155
7231	544	35.26.10.2008	Kokop	DESA	69155
7232	544	35.26.10.2009	Tlokoh	DESA	69155
7233	544	35.26.10.2010	Durjan	DESA	69155
7234	544	35.26.10.2011	Mano'an	DESA	69155
7235	544	35.26.10.2012	Mandung	DESA	69155
7236	544	35.26.10.2013	Bandang Laok	DESA	69155
7237	545	35.26.11.2001	Pesanggrahan	DESA	69163
7238	545	35.26.11.2002	Kwanyar Barat	DESA	69163
7239	545	35.26.11.2003	Ketetang	DESA	69163
7240	545	35.26.11.2004	Dlemer	DESA	69163
7241	545	35.26.11.2005	Morombuh	DESA	69163
7242	545	35.26.11.2006	Tebul	DESA	69163
7243	545	35.26.11.2007	Karang Anyar	DESA	69163
7244	545	35.26.11.2008	Janteh	DESA	69163
7245	545	35.26.11.2009	Somor Koneng	DESA	69163
7246	545	35.26.11.2010	Paoran	DESA	69163
7247	545	35.26.11.2011	Karang Entang	DESA	69163
7248	545	35.26.11.2012	Batah Barat	DESA	69163
7249	545	35.26.11.2013	Batah Timur	DESA	69163
7250	545	35.26.11.2014	Pandanan	DESA	69163
7251	545	35.26.11.2015	Gunung Sereng	DESA	69163
7252	545	35.26.11.2016	Duwek Buter	DESA	69163
7253	546	35.26.12.2001	Kesek	DESA	69164
7254	546	35.26.12.2002	Labang	DESA	69164
7255	546	35.26.12.2003	Jukong	DESA	69164
7256	546	35.26.12.2004	Pangpong	DESA	69164
7257	546	35.26.12.2005	Sukolilo Timur	DESA	69164
7258	546	35.26.12.2006	Sukolilo Barat	DESA	69164
7259	546	35.26.12.2007	Bringen	DESA	69164
7260	546	35.26.12.2008	Ba'engas	DESA	69164
7261	546	35.26.12.2009	Bunajih	DESA	69164
7262	546	35.26.12.2010	Sendang Laok	DESA	69164
7263	546	35.26.12.2011	Sendang Dajah	DESA	69164
7264	546	35.26.12.2012	Petapan	DESA	69164
7265	546	35.26.12.2013	Morkepek	DESA	69164
7266	547	35.26.13.2001	Tanah Merah Dajah	DESA	69172
7267	547	35.26.13.2002	Tanah Merah Laok	DESA	69172
7268	547	35.26.13.2003	Petrah	DESA	69172
7269	547	35.26.13.2004	Jangkar	DESA	69172
7270	547	35.26.13.2005	Pettong	DESA	69172
7271	547	35.26.13.2006	Kendaban	DESA	69172
7272	547	35.26.13.2007	Dumajah	DESA	69172
7273	547	35.26.13.2008	Pacentan	DESA	69172
7274	547	35.26.13.2009	Baipajung	DESA	69172
7275	547	35.26.13.2010	Tlomar	DESA	69172
7276	547	35.26.13.2011	Rongdurin	DESA	69172
7277	547	35.26.13.2012	Landak	DESA	69172
7278	547	35.26.13.2013	Basanah	DESA	69172
7279	547	35.26.13.2014	Poter	DESA	69172
7280	547	35.26.13.2015	Patemon	DESA	69172
7281	547	35.26.13.2016	Dlambah Dajah	DESA	69172
7282	547	35.26.13.2017	Dlambah Laok	DESA	69172
7283	547	35.26.13.2018	Mrecah	DESA	69172
7284	547	35.26.13.2019	Buddan	DESA	69172
7285	547	35.26.13.2020	Batangan	DESA	69172
7286	547	35.26.13.2021	Padurungan	DESA	69172
7287	547	35.26.13.2022	Pangeleyan	DESA	69172
7288	547	35.26.13.2023	Kranggan Barat	DESA	69172
7289	548	35.26.14.2001	Soket Laok	DESA	69165
7290	548	35.26.14.2002	Soket Dajah	DESA	69165
7291	548	35.26.14.2003	Pamorah	DESA	69165
7292	548	35.26.14.2004	Banyubeseh	DESA	69165
7293	548	35.26.14.2005	Pocong	DESA	69165
7294	548	35.26.14.2006	Tragah	DESA	69165
7295	548	35.26.14.2007	Karang Leman	DESA	69165
7296	548	35.26.14.2008	Duko Tambin	DESA	69165
7297	548	35.26.14.2009	Keteleng	DESA	69165
7298	548	35.26.14.2010	Alang Alang	DESA	69165
7299	548	35.26.14.2011	Kemoning	DESA	69165
7300	548	35.26.14.2012	Tambin	DESA	69165
7301	548	35.26.14.2013	Bajeman	DESA	69165
7302	548	35.26.14.2014	Jaddung	DESA	69165
7303	548	35.26.14.2015	Pacangan	DESA	69165
7304	548	35.26.14.2016	Bancang	DESA	69165
7305	548	35.26.14.2017	Jaah	DESA	69165
7306	548	35.26.14.2018	Masaran	DESA	69165
7307	549	35.26.15.2001	Blega	DESA	69174
7308	549	35.26.15.2002	Rosep	DESA	69174
7309	549	35.26.15.2003	Nyor Manes	DESA	69174
7310	549	35.26.15.2004	Alas Rajah	DESA	69174
7311	549	35.26.15.2005	Blega Oloh	DESA	69174
7312	549	35.26.15.2006	Karang Nangkah	DESA	69174
7313	549	35.26.15.2007	Karang Panasan	DESA	69174
7314	549	35.26.15.2008	Karang Gayam	DESA	69174
7315	549	35.26.15.2009	Lomaer	DESA	69174
7316	549	35.26.15.2010	Bates	DESA	69174
7317	549	35.26.15.2011	Lombang Laok	DESA	69174
7318	549	35.26.15.2012	Lombang Dajah	DESA	69174
7319	549	35.26.15.2013	Karpote	DESA	69174
7320	549	35.26.15.2014	Kajjan	DESA	69174
7321	549	35.26.15.2015	Panjalinan	DESA	69174
7322	549	35.26.15.2016	Pangeran Gadungan	DESA	69174
7323	549	35.26.15.2017	Kampao	DESA	69174
7324	549	35.26.15.2018	Ko'olan	DESA	69174
7325	549	35.26.15.2019	Gigir	DESA	69174
7326	550	35.26.16.2001	Patereman	DESA	69166
7329	550	35.26.16.2004	Neroh	DESA	69166
7330	550	35.26.16.2005	Langpanggang	DESA	69166
7331	550	35.26.16.2006	Patengteng	DESA	69166
7332	550	35.26.16.2007	Serabi Barat	DESA	69166
7333	550	35.26.16.2008	Serabi Timur	DESA	69166
7334	550	35.26.16.2009	Pangpajung	DESA	69166
7335	550	35.26.16.2010	Karang Anyar	DESA	69166
7336	550	35.26.16.2011	Alas Kokon	DESA	69166
7337	550	35.26.16.2012	Pakong	DESA	69166
7338	550	35.26.16.2013	Glisgis	DESA	69166
7339	550	35.26.16.2014	Brakas Dajah	DESA	69166
7340	550	35.26.16.2015	Modung	DESA	69166
7341	550	35.26.16.2016	Suwaan	DESA	69166
7342	550	35.26.16.2017	Manggaan	DESA	69166
7343	551	35.26.17.2001	Bandung	DESA	69175
7344	551	35.26.17.2002	Konang	DESA	69175
7345	551	35.26.17.2003	Genteng	DESA	69175
7346	551	35.26.17.2004	Pakes	DESA	69175
7347	551	35.26.17.2005	Cangkareman	DESA	69175
7348	551	35.26.17.2006	Sen Asen	DESA	69175
7349	551	35.26.17.2007	Sambiyan	DESA	69175
7350	551	35.26.17.2008	Campor	DESA	69175
7351	551	35.26.17.2009	Galis Dajah	DESA	69175
7352	551	35.26.17.2010	Kanegarah	DESA	69175
7353	551	35.26.17.2011	Durin Barat	DESA	69175
7354	551	35.26.17.2012	Durin Timur	DESA	69175
7355	551	35.26.17.2013	Batokaban	DESA	69175
7356	552	35.26.18.2001	Tellok	DESA	69173
7357	552	35.26.18.2002	Daleman	DESA	69173
7358	552	35.26.18.2003	Blateran	DESA	69173
7359	552	35.26.18.2004	Paterongan	DESA	69173
7360	552	35.26.18.2005	Kajuanak	DESA	69173
7361	552	35.26.18.2006	Longkek	DESA	69173
7362	552	35.26.18.2007	Galis	DESA	69173
7363	552	35.26.18.2008	Pekadan	DESA	69173
7364	552	35.26.18.2009	Bangpendah	DESA	69173
7365	552	35.26.18.2010	Paka'an Dajah	DESA	69173
7366	552	35.26.18.2011	Paka'an Laok	DESA	69173
7367	552	35.26.18.2012	Kranggan Timur	DESA	69173
7368	552	35.26.18.2013	Separah	DESA	69173
7369	552	35.26.18.2014	Banjar	DESA	69173
7370	552	35.26.18.2015	Tlagah	DESA	69173
7371	552	35.26.18.2016	Lantek Barat	DESA	69173
7372	552	35.26.18.2017	Lantek Timor	DESA	69173
7373	552	35.26.18.2018	Kelbung	DESA	69173
7374	552	35.26.18.2019	Banyu Bunih	DESA	69173
7375	552	35.26.18.2020	Sadah	DESA	69173
7376	552	35.26.18.2021	Sorpa	DESA	69173
7377	553	35.27.01.2001	Noreh	DESA	69273
7378	553	35.27.01.2002	Labuhan	DESA	69273
7379	553	35.27.01.2003	Taman	DESA	69273
7380	553	35.27.01.2004	Sreseh	DESA	69273
7381	553	35.27.01.2005	Disanah	DESA	69273
7382	553	35.27.01.2006	Marparan	DESA	69273
7383	553	35.27.01.2007	Klobur	DESA	69273
7384	553	35.27.01.2008	Labang	DESA	69273
7385	553	35.27.01.2009	Bundah	DESA	69273
7386	553	35.27.01.2010	Bangsah	DESA	69273
7387	553	35.27.01.2011	Plasah	DESA	69273
7388	553	35.27.01.2012	Junok	DESA	69273
7389	554	35.27.02.2007	Dulang	DESA	69270
7390	554	35.27.02.2008	Patarongan	DESA	69270
7391	554	35.27.02.2009	Pangongsean	DESA	69270
7392	554	35.27.02.2010	Krampon	DESA	69270
7393	554	35.27.02.2011	Bringinnonggal	DESA	69270
7394	554	35.27.02.2012	Torjun	DESA	69270
7395	554	35.27.02.2013	Patapan	DESA	69270
7396	554	35.27.02.2014	Jeruk Porot	DESA	69270
7397	554	35.27.02.2015	Kodak	DESA	69270
7398	554	35.27.02.2016	Kanjar	DESA	69270
7399	554	35.27.02.2017	Kara	DESA	69270
7400	554	35.27.02.2018	Tanah Merah	DESA	69270
7401	555	35.27.03.1003	Polagan	KELURAHAN	69215
7402	555	35.27.03.1004	Banyuanyar	KELURAHAN	69216
7403	555	35.27.03.1006	Rongtengah	KELURAHAN	69216
7404	555	35.27.03.1007	Karang Dalam	KELURAHAN	69216
7405	555	35.27.03.1008	Gunung Sekar	KELURAHAN	69216
7406	555	35.27.03.1009	Dalpenang	KELURAHAN	69212
7407	555	35.27.03.2001	P. Mandangin	DESA	69216
7408	555	35.27.03.2002	Aengsareh	DESA	69216
7409	555	35.27.03.2005	Gunung Maddah	DESA	69216
7410	555	35.27.03.2010	Panggung	DESA	69216
7411	555	35.27.03.2011	Taman Sareh	DESA	69216
7412	555	35.27.03.2012	Pakalongan	DESA	69216
7413	555	35.27.03.2013	Tanggumong	DESA	69216
7414	555	35.27.03.2014	Kamuning	DESA	69216
7415	555	35.27.03.2015	Banyumas	DESA	69216
7416	555	35.27.03.2016	Pangelen	DESA	69216
7417	555	35.27.03.2017	Paseyan	DESA	69216
7418	555	35.27.03.2018	Baruh	DESA	69216
7419	556	35.27.04.2001	Taddan	DESA	69281
7420	556	35.27.04.2002	Banjar Talela	DESA	69281
7421	556	35.27.04.2003	Tamba'an	DESA	69281
7422	556	35.27.04.2004	Prajjan	DESA	69281
7423	556	35.27.04.2005	Dharma Camplong	DESA	69281
7424	556	35.27.04.2006	Batukarang	DESA	69281
7425	556	35.27.04.2007	Sejati	DESA	69281
7426	556	35.27.04.2008	Dharma Tanjung	DESA	69281
7427	556	35.27.04.2009	Rabasan	DESA	69281
7428	556	35.27.04.2010	Banjartabulu	DESA	69281
7429	556	35.27.04.2011	Anggersek	DESA	69281
7430	556	35.27.04.2012	Madupat	DESA	69281
7431	556	35.27.04.2013	Pamola'an	DESA	69281
7432	556	35.27.04.2014	Plampa'an	DESA	69281
7433	557	35.27.05.2001	Kebun Sareh	DESA	69291
7434	557	35.27.05.2002	Karangnangger	DESA	69291
7435	557	35.27.05.2003	Rapa Laok	DESA	69291
7436	557	35.27.05.2004	Rapa Daya	DESA	69291
7437	557	35.27.05.2005	Astapah	DESA	69291
7438	557	35.27.05.2006	Sogian	DESA	69291
7439	557	35.27.05.2007	Gersempal	DESA	69291
7440	557	35.27.05.2008	Temoran	DESA	69291
7441	557	35.27.05.2009	Meteng	DESA	69291
7442	557	35.27.05.2010	Madulang	DESA	69291
7443	557	35.27.05.2011	Kamondung	DESA	69291
7444	557	35.27.05.2012	Omben	DESA	69291
7445	557	35.27.05.2013	Tambak	DESA	69291
7446	557	35.27.05.2014	Angsokah	DESA	69291
7447	557	35.27.05.2015	Jranguan	DESA	69291
7448	557	35.27.05.2016	Rongdalam	DESA	69291
7449	557	35.27.05.2017	Napo Laok	DESA	69291
7450	557	35.27.05.2018	Napo Daya	DESA	69291
7451	557	35.27.05.2019	Karanggayam	DESA	69291
7452	557	35.27.05.2020	Pandan	DESA	69291
7453	558	35.27.06.2001	Banyukapah	DESA	69252
7454	558	35.27.06.2002	Rabasan	DESA	69252
7455	558	35.27.06.2003	Rohayu	DESA	69252
7456	558	35.27.06.2004	Kedungdung	DESA	69252
7457	558	35.27.06.2005	Komis	DESA	69252
7458	558	35.27.06.2006	Bajrasoka	DESA	69252
7459	558	35.27.06.2007	Kramat	DESA	69252
7460	558	35.27.06.2008	Nyeloh	DESA	69252
7461	558	35.27.06.2009	Banjar	DESA	69252
7462	558	35.27.06.2010	Ombul	DESA	69252
7463	558	35.27.06.2011	Pajeruan	DESA	69252
7464	558	35.27.06.2012	Moktesareh	DESA	69252
7465	558	35.27.06.2013	Batoporo Barat	DESA	69252
7466	558	35.27.06.2014	Batoporo Timur	DESA	69252
7467	558	35.27.06.2015	Gunungeleh	DESA	69252
7468	558	35.27.06.2016	Daleman	DESA	69252
7469	558	35.27.06.2017	Pasarenan	DESA	69252
7470	558	35.27.06.2018	Palenggian	DESA	69252
7471	559	35.27.07.2001	Asemraja	DESA	69272
7472	559	35.27.07.2002	Plakaran	DESA	69272
7473	559	35.27.07.2003	Asemnonggal	DESA	69272
7474	559	35.27.07.2004	Majangan	DESA	69272
7475	559	35.27.07.2005	Margantoko	DESA	69272
7476	559	35.27.07.2006	Penyepen	DESA	69272
7477	559	35.27.07.2007	Taman	DESA	69272
7478	559	35.27.07.2008	Jrengik	DESA	69272
7479	559	35.27.07.2009	Kalangan Prao	DESA	69272
7480	559	35.27.07.2010	Kotah	DESA	69272
7481	559	35.27.07.2011	Jungkarang	DESA	69272
7482	559	35.27.07.2012	Mlakah	DESA	69272
7483	559	35.27.07.2013	Bancelok	DESA	69272
7484	559	35.27.07.2014	Buker	DESA	69272
7485	560	35.27.08.2001	Karanganyar	DESA	69253
7486	560	35.27.08.2002	Baturasang	DESA	69253
7487	560	35.27.08.2003	Mambulu Barat	DESA	69253
7488	560	35.27.08.2004	Bringin	DESA	69253
7489	560	35.27.08.2005	Samaran	DESA	69253
7490	560	35.27.08.2006	Tambelangan	DESA	69253
7491	560	35.27.08.2007	Barunggagah	DESA	69253
7492	560	35.27.08.2008	Banjarbillah	DESA	69253
7493	560	35.27.08.2009	Somber	DESA	69253
7494	560	35.27.08.2010	Birem	DESA	69253
7495	561	35.27.09.2001	Olor	DESA	69263
7496	561	35.27.09.2002	Planggaran Barat	DESA	69263
7497	561	35.27.09.2003	Planggaran Timur	DESA	69263
7498	561	35.27.09.2004	Tolang	DESA	69263
7499	561	35.27.09.2005	Lar Lar	DESA	69263
7500	561	35.27.09.2006	Tlagah	DESA	69263
7501	561	35.27.09.2007	Nagasareh	DESA	69263
7502	561	35.27.09.2008	Trapang	DESA	69263
7503	561	35.27.09.2009	Terosan	DESA	69263
7504	561	35.27.09.2010	Asem Jaran	DESA	69263
7505	561	35.27.09.2011	Kembang Jeruk	DESA	69263
7506	561	35.27.09.2012	Morbatoh	DESA	69263
7507	561	35.27.09.2013	Montor	DESA	69263
7508	561	35.27.09.2014	Tebanah	DESA	69263
7509	561	35.27.09.2015	Nepa	DESA	69263
7510	561	35.27.09.2016	Batioh	DESA	69263
7511	561	35.27.09.2017	Masaran	DESA	69263
7512	561	35.27.09.2018	Banyuates	DESA	69263
7513	561	35.27.09.2019	Jatra Timur	DESA	69263
7514	561	35.27.09.2020	Tapa'an	DESA	69263
7515	562	35.27.10.2008	Lepelle	DESA	69255
7516	562	35.27.10.2009	Bapelle	DESA	69255
7517	562	35.27.10.2010	Sawah Tengah	DESA	69255
7518	562	35.27.10.2011	Torjunan	DESA	69255
7519	562	35.27.10.2012	Tragih	DESA	69255
7520	562	35.27.10.2013	Jelgung	DESA	69255
7521	562	35.27.10.2014	Robatal	DESA	69255
7522	562	35.27.10.2015	Gunung Rancak	DESA	69255
7523	562	35.27.10.2016	Pandiyangan	DESA	69255
7524	563	35.27.11.2001	Tobai Barat	DESA	69262
7525	563	35.27.11.2002	Tobai Tengah	DESA	69262
7526	563	35.27.11.2003	Tobai Timur	DESA	69262
7527	563	35.27.11.2004	Bira Tengah	DESA	69262
7528	563	35.27.11.2005	Bira Timur	DESA	69262
7529	563	35.27.11.2006	Sokobanah Laok	DESA	69262
7530	563	35.27.11.2007	Tamberu Laok	DESA	69262
7531	563	35.27.11.2008	Tamberu Daya	DESA	69262
7532	563	35.27.11.2009	Sokobanah Tengah	DESA	69262
7533	563	35.27.11.2010	Sokobanah Daya	DESA	69262
7534	563	35.27.11.2011	Tamberu Barat	DESA	69262
7535	563	35.27.11.2012	Tamberu Timur	DESA	69262
7536	564	35.27.12.2001	Paopale Laok	DESA	69261
7537	564	35.27.12.2002	Bunten Barat	DESA	69261
7538	564	35.27.12.2003	Bunten Timur	DESA	69261
7539	564	35.27.12.2004	Pancor	DESA	69261
7540	564	35.27.12.2005	Karanganyar	DESA	69261
7541	564	35.27.12.2006	Pangereman	DESA	69261
7542	564	35.27.12.2007	Bira Barat	DESA	69261
7543	564	35.27.12.2008	Ketapang Timur	DESA	69261
7544	564	35.27.12.2009	Ketapang Daya	DESA	69261
7545	564	35.27.12.2010	Ketapang Laok	DESA	69261
7546	564	35.27.12.2011	Ketapang Barat	DESA	69261
7547	564	35.27.12.2012	Paopale Daya	DESA	69261
7548	564	35.27.12.2013	Rabiyan	DESA	69261
7549	564	35.27.12.2014	Banyusokah	DESA	69261
7550	565	35.27.13.2001	Pangarengan	DESA	69271
7551	565	35.27.13.2002	Apa an	DESA	69271
7552	565	35.27.13.2003	Gulbung	DESA	69271
7553	565	35.27.13.2004	Panyirangan	DESA	69271
7554	565	35.27.13.2005	Pacangga an	DESA	69271
7555	565	35.27.13.2006	Ragung	DESA	69271
7556	566	35.27.14.2001	Blu uran	DESA	69254
7557	566	35.27.14.2002	Tlambah	DESA	69254
7558	566	35.27.14.2003	Bulmatet	DESA	69254
7559	566	35.27.14.2004	Poreh	DESA	69254
7560	566	35.27.14.2005	Karangpenang Oloh	DESA	69254
7561	566	35.27.14.2006	Karangpenang Onjur	DESA	69254
7562	566	35.27.14.2007	Gunung Kesan	DESA	69254
7563	567	35.28.01.2001	Dabuan	DESA	69371
7564	567	35.28.01.2002	Terrak	DESA	69371
7565	567	35.28.01.2003	Mangar	DESA	69371
7566	567	35.28.01.2004	Bandaran	DESA	69371
7567	567	35.28.01.2005	Kramat	DESA	69371
7568	567	35.28.01.2006	Ambat	DESA	69371
7569	567	35.28.01.2007	Branta Pesisir	DESA	69371
7570	567	35.28.01.2008	Tlanakan	DESA	69371
7571	567	35.28.01.2009	Branta Tinggi	DESA	69371
7572	567	35.28.01.2010	Tlesah	DESA	69371
7573	567	35.28.01.2011	Larangan Tokol	DESA	69371
7574	567	35.28.01.2012	Ceguk	DESA	69371
7575	567	35.28.01.2013	Panglegur	DESA	69371
7576	567	35.28.01.2014	Bukek	DESA	69371
7577	567	35.28.01.2015	Gugul	DESA	69371
7578	567	35.28.01.2016	Larangan Slampar	DESA	69371
7579	567	35.28.01.2017	Taro'an	DESA	69371
7580	568	35.28.02.1018	Barurambat Timur	KELURAHAN	69321
7581	568	35.28.02.1019	Lawangan Daya	KELURAHAN	69323
7582	568	35.28.02.2001	Tanjung	DESA	69323
7583	568	35.28.02.2002	Padelegan	DESA	69323
7584	568	35.28.02.2003	Majungan	DESA	69323
7585	568	35.28.02.2004	Pagagan	DESA	69323
7586	568	35.28.02.2005	Jarin	DESA	69323
7587	568	35.28.02.2006	Baddurih	DESA	69323
7588	568	35.28.02.2007	Buddih	DESA	69323
7589	568	35.28.02.2008	Sopa'ah	DESA	69323
7590	568	35.28.02.2009	Prekbun	DESA	69323
7591	568	35.28.02.2010	Durbuk	DESA	69323
7592	568	35.28.02.2011	Pademawu Barat	DESA	69323
7593	568	35.28.02.2012	Pademawu Timur	DESA	69323
7594	568	35.28.02.2013	Bunder	DESA	69323
7595	568	35.28.02.2014	Dasok	DESA	69323
7596	568	35.28.02.2015	Murtajih	DESA	69323
7597	568	35.28.02.2016	Sumedangan	DESA	69323
7598	568	35.28.02.2017	Lemper	DESA	69323
7599	568	35.28.02.2020	Sentol	DESA	69323
7600	568	35.28.02.2021	Tambung	DESA	69323
7601	568	35.28.02.2022	Buddagan	DESA	69323
7602	569	35.28.03.2001	Tobungan	DESA	69382
7603	569	35.28.03.2002	Konang	DESA	69382
7604	569	35.28.03.2003	Pandan	DESA	69382
7605	569	35.28.03.2004	Lembung	DESA	69382
7606	569	35.28.03.2005	Galis	DESA	69382
7607	569	35.28.03.2006	Bulay	DESA	69382
7608	569	35.28.03.2007	Pagendingan	DESA	69382
7609	569	35.28.03.2008	Ponteh	DESA	69382
7610	569	35.28.03.2009	Polagan	DESA	69382
7611	569	35.28.03.2010	Artodung	DESA	69382
7612	570	35.28.04.1001	Kangenan	KELURAHAN	69317
7613	570	35.28.04.1003	Patemon	KELURAHAN	69312
7614	570	35.28.04.1011	Bugih	KELURAHAN	69316
7615	570	35.28.04.1012	Jungcangcang	KELURAHAN	69317
7616	570	35.28.04.1013	Parteker	KELURAHAN	69311
7617	570	35.28.04.1014	Barurambat Kota	KELURAHAN	69317
7618	570	35.28.04.1015	Gladak Anyar	KELURAHAN	69317
7619	570	35.28.04.1016	Kolpajung	KELURAHAN	69314
7620	570	35.28.04.1017	Kowel	KELURAHAN	69317
7621	570	35.28.04.2002	Panempan	DESA	69317
7622	570	35.28.04.2004	Laden	DESA	69317
7623	570	35.28.04.2005	Jalmak	DESA	69317
7624	570	35.28.04.2006	Teja Barat	DESA	69317
7625	570	35.28.04.2007	Teja Timur	DESA	69317
7626	570	35.28.04.2008	Bettet	DESA	69317
7627	570	35.28.04.2009	Nyalabu Laok	DESA	69317
7628	570	35.28.04.2010	Nyalabu Daya	DESA	69317
7629	570	35.28.04.2018	Toronan	DESA	69317
7630	571	35.28.05.2001	Karang Anyar	DESA	69363
7631	571	35.28.05.2002	Toket	DESA	69363
7632	571	35.28.05.2003	Candi Burung	DESA	69363
7633	571	35.28.05.2004	Batu Kalangan	DESA	69363
7634	571	35.28.05.2005	Gro'om	DESA	69363
7635	571	35.28.05.2006	Srambah	DESA	69363
7636	571	35.28.05.2007	Pangtonggal	DESA	69363
7637	571	35.28.05.2008	Samiran	DESA	69363
7638	571	35.28.05.2009	Kodik	DESA	69363
7639	571	35.28.05.2010	Klampar	DESA	69363
7640	571	35.28.05.2011	Samatan	DESA	69363
7641	571	35.28.05.2012	Lenteng	DESA	69363
7642	571	35.28.05.2013	Talangoh	DESA	69363
7643	571	35.28.05.2014	Billa'an	DESA	69363
7644	571	35.28.05.2015	Rangperang Laok	DESA	69363
7645	571	35.28.05.2016	Rangperang Daja	DESA	69363
7646	571	35.28.05.2017	Banyubulu	DESA	69363
7647	571	35.28.05.2018	Pangorayan	DESA	69363
7648	571	35.28.05.2019	Panglemah	DESA	69363
7649	571	35.28.05.2020	Mapper	DESA	69363
7650	571	35.28.05.2021	Proppo	DESA	69363
7651	571	35.28.05.2022	Jambringin	DESA	69363
7652	571	35.28.05.2023	Campor	DESA	69363
7653	571	35.28.05.2024	Panaguan	DESA	69363
7654	571	35.28.05.2025	Pangbatok	DESA	69363
7655	571	35.28.05.2026	Tattangoh	DESA	69363
7656	571	35.28.05.2027	Badung	DESA	69363
7657	572	35.28.06.2001	Banyupelle	DESA	69362
7658	572	35.28.06.2002	Rek Kerrek	DESA	69362
7659	572	35.28.06.2003	Angsanah	DESA	69362
7660	572	35.28.06.2004	Akkor	DESA	69362
7661	572	35.28.06.2005	Larangan Badung	DESA	69362
7662	572	35.28.06.2006	Panaan	DESA	69362
7663	572	35.28.06.2007	Potoan Laok	DESA	69362
7664	572	35.28.06.2008	Patoan Daja	DESA	69362
7665	572	35.28.06.2009	Kacok	DESA	69362
7666	572	35.28.06.2010	Rombuh	DESA	69362
7667	572	35.28.06.2011	Palengaan Laok	DESA	69362
7668	572	35.28.06.2012	Palengaan Dajah	DESA	69362
7669	573	35.28.07.2001	Plakpak	DESA	69361
7670	573	35.28.07.2002	Palesanggar	DESA	69361
7671	573	35.28.07.2003	Pegantenan	DESA	69361
7672	573	35.28.07.2004	Bulangan Branta	DESA	69361
7673	573	35.28.07.2005	Bulangan Barat	DESA	69361
7674	573	35.28.07.2006	Bulangan Haji	DESA	69361
7675	573	35.28.07.2007	Tlagah	DESA	69361
7676	573	35.28.07.2008	Bulangan Timur	DESA	69361
7677	573	35.28.07.2009	Tebul Timur	DESA	69361
7678	573	35.28.07.2010	Tebul Barat	DESA	69361
7679	573	35.28.07.2011	Ambender	DESA	69361
7680	573	35.28.07.2012	Pasanggar	DESA	69361
7681	573	35.28.07.2013	Tanjung	DESA	69361
7682	574	35.28.08.2001	Peltong	DESA	69383
7683	574	35.28.08.2002	Blumbungan	DESA	69383
7684	574	35.28.08.2003	Trasak	DESA	69383
7685	574	35.28.08.2004	Tentenan Barat	DESA	69383
7686	574	35.28.08.2005	Tentenan Timur	DESA	69383
7687	574	35.28.08.2006	Grujugan	DESA	69383
7688	574	35.28.08.2007	Larangan Luar	DESA	69383
7689	574	35.28.08.2008	Larangan Dalam	DESA	69383
7690	574	35.28.08.2009	Panaguan	DESA	69383
7691	574	35.28.08.2010	Montok	DESA	69383
7692	574	35.28.08.2011	Taraban	DESA	69383
7693	574	35.28.08.2012	Duko Timur	DESA	69383
7694	574	35.28.08.2013	Lancar	DESA	69383
7695	574	35.28.08.2014	Kaduara Barat	DESA	69383
7696	575	35.28.09.2001	Bicorong	DESA	69352
7697	575	35.28.09.2002	Klompang Barat	DESA	69352
7698	575	35.28.09.2003	Klompang Timur	DESA	69352
7699	575	35.28.09.2004	Cenlecen	DESA	69352
7700	575	35.28.09.2005	Bajang	DESA	69352
7701	575	35.28.09.2006	Banban	DESA	69352
7702	575	35.28.09.2007	Somalang	DESA	69352
7703	575	35.28.09.2008	Palalang	DESA	69352
7704	575	35.28.09.2009	Seddur	DESA	69352
7705	575	35.28.09.2010	Pakong	DESA	69352
7706	575	35.28.09.2011	Bandungan	DESA	69352
7707	575	35.28.09.2012	Lebbek	DESA	69352
7708	576	35.28.10.2001	Bajur	DESA	69353
7709	576	35.28.10.2002	Sumber Waru	DESA	69353
7710	576	35.28.10.2003	Tampojung Pregih	DESA	69353
7711	576	35.28.10.2004	Tampojung Guwa	DESA	69353
7712	576	35.28.10.2005	Tampojung Tengah	DESA	69353
7713	576	35.28.10.2006	Tampojung Tenggina	DESA	69353
7714	576	35.28.10.2007	Ragang	DESA	69353
7715	576	35.28.10.2008	Sana Laok	DESA	69353
7716	576	35.28.10.2009	Waru Timur	DESA	69353
7717	576	35.28.10.2010	Waru Barat	DESA	69353
7718	576	35.28.10.2011	Tlonto Ares	DESA	69353
7719	576	35.28.10.2012	Tagangser Laok	DESA	69353
7720	577	35.28.11.2001	Bujur Barat	DESA	69354
7721	577	35.28.11.2002	Pangereman	DESA	69354
7722	577	35.28.11.2003	Bangserreh	DESA	69354
7723	577	35.28.11.2004	Lesong Laok	DESA	69354
7724	577	35.28.11.2005	Ponjanan Barat	DESA	69354
7725	577	35.28.11.2006	Ponjanan Timur	DESA	69354
7726	577	35.28.11.2007	Kapong	DESA	69354
7727	577	35.28.11.2008	Lesong Daja	DESA	69354
7728	577	35.28.11.2009	Batu Bintang	DESA	69354
7729	577	35.28.11.2010	Blaban	DESA	69354
7730	577	35.28.11.2011	Tamberu	DESA	69354
7731	577	35.28.11.2012	Bujur Tengah	DESA	69354
7732	577	35.28.11.2013	Bujur Timur	DESA	69354
7733	578	35.28.12.2001	Pamaroh	DESA	69355
7734	578	35.28.12.2002	Pamoroh	DESA	69355
7735	578	35.28.12.2003	Sokolelah	DESA	69355
7736	578	35.28.12.2004	Gagah	DESA	69355
7737	578	35.28.12.2005	Kertagena Laok	DESA	69355
7738	578	35.28.12.2006	Kertagena Tengah	DESA	69355
7739	578	35.28.12.2007	Bungbaruh	DESA	69355
7740	578	35.28.12.2008	Kadur	DESA	69355
7741	578	35.28.12.2009	Bangkes	DESA	69355
7742	578	35.28.12.2010	Kertagena Dajah	DESA	69355
7743	579	35.28.13.2001	Sana Tengah	DESA	69356
7744	579	35.28.13.2002	Sana Daja	DESA	69356
7745	579	35.28.13.2003	Tagangser Daja	DESA	69356
7746	579	35.28.13.2004	Sotabar	DESA	69356
7747	579	35.28.13.2005	Tlonto Raja	DESA	69356
7748	579	35.28.13.2006	Dempo Barat	DESA	69356
7749	579	35.28.13.2007	Dempo Timur	DESA	69356
7750	579	35.28.13.2008	Bindang	DESA	69356
7751	579	35.28.13.2009	Batokerbuy	DESA	69356
7752	580	35.29.01.1015	Kepanjin	KELURAHAN	69415
7753	580	35.29.01.1016	Pajagalan	KELURAHAN	69416
7754	580	35.29.01.1017	Bangselok	KELURAHAN	69416
7755	580	35.29.01.1018	Karangduak	KELURAHAN	69417
7756	580	35.29.01.2005	Kolor	DESA	69417
7757	580	35.29.01.2006	Pabian	DESA	69417
7758	580	35.29.01.2007	Marengan Daya	DESA	69417
7759	580	35.29.01.2008	Kacongan	DESA	69417
7760	580	35.29.01.2009	Paberasan	DESA	69417
7761	580	35.29.01.2010	Parsanga	DESA	69417
7762	580	35.29.01.2011	Bangkal	DESA	69417
7763	580	35.29.01.2012	Kebunan	DESA	69417
7764	580	35.29.01.2013	Pamolokan	DESA	69412
7765	580	35.29.01.2014	Pangarangan	DESA	69412
7766	580	35.29.01.2019	Pandian	DESA	69414
7767	580	35.29.01.2020	Kebunagung	DESA	69413
7768	581	35.29.02.2001	Pinggirpapas	DESA	69471
7769	581	35.29.02.2002	Karanganyar	DESA	69471
7770	581	35.29.02.2003	Marengan Laok	DESA	69471
7771	581	35.29.02.2004	Kertasada	DESA	69471
7772	581	35.29.02.2005	Kalimook	DESA	69471
7773	581	35.29.02.2006	Kalianget Barat	DESA	69471
7774	581	35.29.02.2007	Kalianget Timur	DESA	69471
7775	582	35.29.03.2001	Kasengan	DESA	69452
7776	582	35.29.03.2002	Lalangon	DESA	69452
7777	582	35.29.03.2003	Tenonan	DESA	69452
7778	582	35.29.03.2004	Lanjuk	DESA	69452
7779	582	35.29.03.2005	Gadding	DESA	69452
7780	582	35.29.03.2006	Giring	DESA	69452
7781	582	35.29.03.2007	Gunung Kembar	DESA	69452
7782	582	35.29.03.2008	Jaba'an	DESA	69452
7783	582	35.29.03.2009	Manding Laok	DESA	69452
7784	582	35.29.03.2010	Manding Timur	DESA	69452
7785	582	35.29.03.2011	Manding Daya	DESA	69452
7786	583	35.29.04.2001	Talango	DESA	69481
7787	583	35.29.04.2002	Padike	DESA	69481
7788	583	35.29.04.2003	Cabbiya	DESA	69481
7789	583	35.29.04.2004	Essang	DESA	69481
7790	583	35.29.04.2005	Kombang	DESA	69481
7791	583	35.29.04.2006	Poteran	DESA	69481
7792	583	35.29.04.2007	Palasa	DESA	69481
7793	583	35.29.04.2008	Gapurana	DESA	69481
7794	584	35.29.05.2001	Guluk Manjung	DESA	69466
7795	584	35.29.05.2002	Kapedi	DESA	69466
7796	584	35.29.05.2003	Pakandangan Barat	DESA	69466
7797	584	35.29.05.2004	Pakandangan Tengah	DESA	69466
7798	584	35.29.05.2005	Pakandangan Sangra	DESA	69466
7799	584	35.29.05.2006	Aeng Dake	DESA	69466
7800	584	35.29.05.2007	Aeng Baja Kenek	DESA	69466
7801	584	35.29.05.2008	Bluto	DESA	69466
7802	584	35.29.05.2009	Lobuk	DESA	69466
7803	584	35.29.05.2010	Bumbungan	DESA	69466
7804	584	35.29.05.2011	Masaran	DESA	69466
7805	584	35.29.05.2012	Palongan	DESA	69466
7806	584	35.29.05.2013	Aeng Baja Raja	DESA	69466
7807	584	35.29.05.2014	Karang Campaka	DESA	69466
7808	584	35.29.05.2015	Sera Barat	DESA	69466
7809	584	35.29.05.2016	Sera Tengah	DESA	69466
7810	584	35.29.05.2017	Sera Timur	DESA	69466
7811	584	35.29.05.2018	Gingging	DESA	69466
7812	584	35.29.05.2019	Errabu	DESA	69466
7813	584	35.29.05.2020	Gilang	DESA	69466
7814	585	35.29.06.2001	Pagar Batu	DESA	69467
7815	585	35.29.06.2002	Tanjung	DESA	69467
7816	585	35.29.06.2003	Kebundadap Timur	DESA	69467
7817	585	35.29.06.2004	Langsar	DESA	69467
7818	585	35.29.06.2005	Kebundadap Barat	DESA	69467
7819	585	35.29.06.2006	Saroka	DESA	69467
7820	585	35.29.06.2007	Tanamerah	DESA	69467
7821	585	35.29.06.2008	Nambakor	DESA	69467
7822	585	35.29.06.2009	Saronggi	DESA	69467
7823	585	35.29.06.2010	Moangan	DESA	69467
7824	585	35.29.06.2011	Juluk	DESA	69467
7825	585	35.29.06.2012	Aengtongtong	DESA	69467
7826	585	35.29.06.2013	Talang	DESA	69467
7827	585	35.29.06.2014	Kambingan Timur	DESA	69467
7828	586	35.29.07.2001	Moncek Barat	DESA	69461
7829	586	35.29.07.2002	Moncek Tengah	DESA	69461
7830	586	35.29.07.2003	Moncek Timur	DESA	69461
7831	586	35.29.07.2004	Banaresep Timur	DESA	69461
7832	586	35.29.07.2005	Tarogan	DESA	69461
7833	586	35.29.07.2006	Kambingan Barat	DESA	69461
7834	586	35.29.07.2007	Poreh	DESA	69461
7835	586	35.29.07.2008	Lenteng Timur	DESA	69461
7836	586	35.29.07.2009	Lembung Timur	DESA	69461
7837	586	35.29.07.2010	Lenteng Barat	DESA	69461
7838	586	35.29.07.2011	Banaresep Barat	DESA	69461
7839	586	35.29.07.2012	Billapora Rebba	DESA	69461
7840	586	35.29.07.2013	Lembung Barat	DESA	69461
7841	586	35.29.07.2014	Ellak Laok	DESA	69461
7842	586	35.29.07.2015	Ellak Daya	DESA	69461
7843	586	35.29.07.2016	Daramista	DESA	69461
7844	586	35.29.07.2017	Jambu	DESA	69461
7845	586	35.29.07.2018	Cangkreng	DESA	69461
7846	586	35.29.07.2019	Meddelan	DESA	69461
7847	586	35.29.07.2020	Sendir	DESA	69461
7848	587	35.29.08.2001	Galis	DESA	69482
7849	587	35.29.08.2002	Gedugan	DESA	69482
7850	587	35.29.08.2003	Bringsang	DESA	69482
7851	587	35.29.08.2004	Aenganyar	DESA	69482
7852	587	35.29.08.2005	Lombang	DESA	69482
7853	587	35.29.08.2006	Jate	DESA	69482
7854	587	35.29.08.2007	Banbaru	DESA	69482
7855	587	35.29.08.2008	Banmaleng	DESA	69482
7856	588	35.29.09.2001	Bakeong	DESA	69463
7857	588	35.29.09.2002	Payudan Dundang	DESA	69463
7858	588	35.29.09.2003	Pordapor	DESA	69463
7859	588	35.29.09.2004	Guluk-guluk	DESA	69463
7860	588	35.29.09.2005	Ketawang Laok	DESA	69463
7861	588	35.29.09.2006	Pananggungan	DESA	69463
7862	588	35.29.09.2007	Bragung	DESA	69463
7863	588	35.29.09.2008	Tambuko	DESA	69463
7864	588	35.29.09.2009	Payudan Nangger	DESA	69463
7865	588	35.29.09.2010	Payudan Daleman	DESA	69463
7866	588	35.29.09.2011	Payudan Karangsokon	DESA	69463
7867	588	35.29.09.2012	Batuampar	DESA	69463
7868	589	35.29.10.2001	Bataal Barat	DESA	69462
7869	589	35.29.10.2002	Bataal Timur	DESA	69462
7870	589	35.29.10.2003	Rombiya Barat	DESA	69462
7871	589	35.29.10.2004	Rombiya Timur	DESA	69462
7872	589	35.29.10.2005	Talaga	DESA	69462
7873	589	35.29.10.2006	Billapora Barat	DESA	69462
7874	589	35.29.10.2007	Billapora Timur	DESA	69462
7875	589	35.29.10.2008	Ganding	DESA	69462
7876	589	35.29.10.2009	Gadu Timur	DESA	69462
7877	589	35.29.10.2010	Gadu Barat	DESA	69462
7878	589	35.29.10.2011	Ketawang Larangan	DESA	69462
7879	589	35.29.10.2012	Ketawang Parebaan	DESA	69462
7880	589	35.29.10.2013	Ketawang Daleman	DESA	69462
7881	589	35.29.10.2014	Ketawang Karay	DESA	69462
7882	590	35.29.11.2001	Kaduara Timur	DESA	69465
7883	590	35.29.11.2002	Sendang	DESA	69465
7884	590	35.29.11.2003	Rombasan	DESA	69465
7885	590	35.29.11.2004	Sentol Laok	DESA	69465
7886	590	35.29.11.2005	Larangan Perreng	DESA	69465
7887	590	35.29.11.2006	Sentol Daya	DESA	69465
7888	590	35.29.11.2007	Pakamban Daya	DESA	69465
7889	590	35.29.11.2008	Pakamban Laok	DESA	69465
7890	590	35.29.11.2009	Jaddung	DESA	69465
7891	590	35.29.11.2010	Pragaan Laok	DESA	69465
7892	590	35.29.11.2011	Pragaan Daya	DESA	69465
7893	590	35.29.11.2012	Prenduan	DESA	69465
7894	590	35.29.11.2013	Aeng Panas	DESA	69465
7895	590	35.29.11.2014	Karduluk	DESA	69465
7896	591	35.29.12.2001	Ambunten Barat	DESA	69455
7897	591	35.29.12.2002	Ambunten Tengah	DESA	69455
7898	591	35.29.12.2003	Ambunten Timur	DESA	69455
7899	591	35.29.12.2004	Tambaagung Barat	DESA	69455
7900	591	35.29.12.2005	Tambaagung Tengah	DESA	69455
7901	591	35.29.12.2006	Tambaagung Ares	DESA	69455
7902	591	35.29.12.2007	Sogian	DESA	69455
7903	591	35.29.12.2008	Tambaagung Timur	DESA	69455
7904	591	35.29.12.2009	Bukabu	DESA	69455
7905	591	35.29.12.2010	Campor Barat	DESA	69455
7906	591	35.29.12.2011	Keles	DESA	69455
7907	591	35.29.12.2012	Campor Timur	DESA	69455
7908	591	35.29.12.2013	Belluk Ares	DESA	69455
7909	591	35.29.12.2014	Belluk Kenek	DESA	69455
7910	591	35.29.12.2015	Belluk Raja	DESA	69455
7911	592	35.29.13.2001	Montorna	DESA	69457
7912	592	35.29.13.2002	Prancak	DESA	69457
7913	592	35.29.13.2003	Campaka	DESA	69457
7914	592	35.29.13.2004	Rajun	DESA	69457
7915	592	35.29.13.2005	Lebeng Timur	DESA	69457
7916	592	35.29.13.2006	Lebeng Barat	DESA	69457
7917	592	35.29.13.2007	Soddara	DESA	69457
7918	592	35.29.13.2008	Pasongsongan	DESA	69457
7919	592	35.29.13.2009	Padangdangan	DESA	69457
7920	592	35.29.13.2010	Panaongan	DESA	69457
7921	593	35.29.14.2001	Slopeng	DESA	69454
7922	593	35.29.14.2002	Semaan	DESA	69454
7923	593	35.29.14.2003	Batubellah Barat	DESA	69454
7924	593	35.29.14.2004	Batubellah Timur	DESA	69454
7925	593	35.29.14.2005	Kecer	DESA	69454
7926	593	35.29.14.2006	Bates	DESA	69454
7927	593	35.29.14.2007	Bringin	DESA	69454
7928	593	35.29.14.2008	Jelbudan	DESA	69454
7929	593	35.29.14.2009	Kerta Barat	DESA	69454
7930	593	35.29.14.2010	Kerta Timur	DESA	69454
7931	593	35.29.14.2011	Nyapar	DESA	69454
7932	593	35.29.14.2012	Dasuk Barat	DESA	69454
7933	593	35.29.14.2013	Dasuk Timur	DESA	69454
7934	593	35.29.14.2014	Dasuk Laok	DESA	69454
7935	593	35.29.14.2015	Mantajun	DESA	69454
7936	594	35.29.15.2001	Mandala	DESA	69456
7937	594	35.29.15.2002	Pakondang	DESA	69456
7938	594	35.29.15.2003	Matanair	DESA	69456
7939	594	35.29.15.2004	Tambaksari	DESA	69456
7940	594	35.29.15.2005	Banasare	DESA	69456
7941	594	35.29.15.2006	Bunbarat	DESA	69456
7942	594	35.29.15.2007	Karang Nangka	DESA	69456
7943	594	35.29.15.2008	Basoka	DESA	69456
7944	594	35.29.15.2009	Duko	DESA	69456
7945	594	35.29.15.2010	Rubaru	DESA	69456
7946	594	35.29.15.2011	Kalebengan	DESA	69456
7947	595	35.29.16.2001	Kolpo	DESA	69473
7948	595	35.29.16.2002	Tamidung	DESA	69473
7949	595	35.29.16.2003	Batang-batang Laok	DESA	69473
7950	595	35.29.16.2004	Batang-Batang Daya	DESA	69473
7951	595	35.29.16.2005	Totosan	DESA	69473
7952	595	35.29.16.2006	Banuaju Barat	DESA	69473
7953	595	35.29.16.2007	Banuaju Timur	DESA	69473
7954	595	35.29.16.2008	Jenangger	DESA	69473
7955	595	35.29.16.2009	Nyabakan Timur	DESA	69473
7956	595	35.29.16.2010	Nyabakan Barat	DESA	69473
7957	595	35.29.16.2011	Jangkong	DESA	69473
7958	595	35.29.16.2012	Legung Barat	DESA	69473
7959	595	35.29.16.2013	Legung Timur	DESA	69473
7960	595	35.29.16.2014	Dapenda	DESA	69473
7961	595	35.29.16.2015	Bilangan	DESA	69473
7962	595	35.29.16.2016	Lombang	DESA	69473
7963	596	35.29.17.2001	Aengmerah	DESA	69453
7964	596	35.29.17.2002	Tengedan	DESA	69453
7965	596	35.29.17.2003	Juruan Laok	DESA	69453
7966	596	35.29.17.2004	Juruan Daya	DESA	69453
7967	596	35.29.17.2005	Badur	DESA	69453
7968	596	35.29.17.2006	Gedang-Gedang	DESA	69453
7969	596	35.29.17.2007	Batuputih Kenek	DESA	69453
7970	596	35.29.17.2008	Batuputih Laok	DESA	69453
7971	596	35.29.17.2009	Batuputih Daya	DESA	69453
7972	596	35.29.17.2010	Bantelan	DESA	69453
7973	596	35.29.17.2011	Larangan Barma	DESA	69453
7974	596	35.29.17.2012	Larangan Kerta	DESA	69453
7975	596	35.29.17.2013	Bulla'an	DESA	69453
7976	596	35.29.17.2014	Sergang	DESA	69453
7977	597	35.29.18.2001	Candi	DESA	69474
7978	597	35.29.18.2002	Jadung	DESA	69474
7979	597	35.29.18.2003	Romben Barat	DESA	69474
7980	597	35.29.18.2004	Romben Rana	DESA	69474
7981	597	35.29.18.2005	Romben Guna	DESA	69474
7982	597	35.29.18.2006	Taman Sare	DESA	69474
7983	597	35.29.18.2007	Bicabbi	DESA	69474
7984	597	35.29.18.2008	Dungkek	DESA	69474
7985	597	35.29.18.2009	Bunpenang	DESA	69474
7986	597	35.29.18.2010	Bungin-bungin	DESA	69474
7987	597	35.29.18.2011	Lapa Taman	DESA	69474
7988	597	35.29.18.2012	Lapa Laok	DESA	69474
7989	597	35.29.18.2013	Lapa Daya	DESA	69474
7990	597	35.29.18.2014	Bancamara	DESA	69474
7991	597	35.29.18.2015	Banra'as	DESA	69474
7992	598	35.29.19.2001	Grujugan	DESA	69472
7993	598	35.29.19.2002	Longos	DESA	69472
7994	598	35.29.19.2003	Andulang	DESA	69472
7995	598	35.29.19.2004	Gapura Timur	DESA	69472
7996	598	35.29.19.2005	Mandala	DESA	69472
7997	598	35.29.19.2006	Gersik Putih	DESA	69472
7998	598	35.29.19.2007	Gapura Tengah	DESA	69472
7999	598	35.29.19.2008	Gapura Barat	DESA	69472
8000	598	35.29.19.2009	Panagan	DESA	69472
8001	598	35.29.19.2010	Palo'lo'an	DESA	69472
8002	598	35.29.19.2011	Banjar Timur	DESA	69472
8003	598	35.29.19.2012	Banjar Barat	DESA	69472
8004	598	35.29.19.2013	Batudinding	DESA	69472
8005	598	35.29.19.2014	Baban	DESA	69472
8006	598	35.29.19.2015	Karangbudi	DESA	69472
8007	598	35.29.19.2016	Braji	DESA	69472
8008	598	35.29.19.2017	Poja	DESA	69472
8009	599	35.29.20.2001	Pancor	DESA	69483
8010	599	35.29.20.2002	Prambanan	DESA	69483
8011	599	35.29.20.2003	Gendang Timur	DESA	69483
8012	599	35.29.20.2004	Karang Tengah	DESA	69483
8013	599	35.29.20.2005	Jambuir	DESA	69483
8014	599	35.29.20.2006	Gayam	DESA	69483
8015	599	35.29.20.2007	Kalowang	DESA	69483
8016	599	35.29.20.2008	Nyamplong	DESA	69483
8017	599	35.29.20.2009	Gendang Barat	DESA	69483
8018	599	35.29.20.2010	Tarebung	DESA	69483
8019	600	35.29.21.2001	Nonggunong	DESA	69484
8020	600	35.29.21.2002	Somber	DESA	69484
8021	600	35.29.21.2003	Tanah Merah	DESA	69484
8022	600	35.29.21.2004	Sokaramme Timur	DESA	69484
8023	600	35.29.21.2005	Sokarami Paseser	DESA	69484
8024	600	35.29.21.2006	Talaga	DESA	69484
8025	600	35.29.21.2007	Rosong	DESA	69484
8026	600	35.29.21.2008	Sonok	DESA	69484
8027	601	35.29.22.2001	Ketupat	DESA	69485
8028	601	35.29.22.2002	Jungkat	DESA	69485
8029	601	35.29.22.2003	Kropoh	DESA	69485
8030	601	35.29.22.2004	Karangnangka	DESA	69485
8031	601	35.29.22.2005	Alas Malang	DESA	69485
8032	601	35.29.22.2006	Poteran	DESA	69485
8033	601	35.29.22.2007	Brakas	DESA	69485
8034	601	35.29.22.2008	Tonduk	DESA	69485
8035	601	35.29.22.2009	Guwa-Guwa	DESA	69485
8036	602	35.29.23.2001	Sukajeruk	DESA	69492
8037	602	35.29.23.2002	Masalima	DESA	69492
8038	602	35.29.23.2003	Masakambing	DESA	69492
8039	602	35.29.23.2004	Kramian	DESA	69492
8040	603	35.29.24.2001	Pajanangger	DESA	69491
8041	603	35.29.24.2008	Sawah Sumur	DESA	69491
8042	603	35.29.24.2009	Paseraman	DESA	69491
8043	603	35.29.24.2010	Gelaman	DESA	69491
8044	603	35.29.24.2011	Buddi	DESA	69491
8045	603	35.29.24.2012	Kolo-kolo	DESA	69491
8046	603	35.29.24.2013	Angkatan	DESA	69491
8047	603	35.29.24.2014	Kalisangka	DESA	69491
8048	603	35.29.24.2015	Bilis-bilis	DESA	69491
8049	603	35.29.24.2016	Laok Jang-Jang	DESA	69491
8050	603	35.29.24.2017	Sumbernangka	DESA	69491
8051	603	35.29.24.2018	Duko	DESA	69491
8052	603	35.29.24.2019	Kalikatak	DESA	69491
8053	603	35.29.24.2020	Arjasa	DESA	69491
8054	603	35.29.24.2021	Kalinganyar	DESA	69491
8055	603	35.29.24.2022	Angon-angon	DESA	69491
8056	603	35.29.24.2023	Sambakati	DESA	69491
8057	603	35.29.24.2024	Pandeman	DESA	69491
8058	603	35.29.24.2025	Pabean	DESA	69491
8059	604	35.29.25.2001	Sepanjang	DESA	69493
8060	604	35.29.25.2002	Tanjung Kiaok	DESA	69493
8061	604	35.29.25.2003	Sakala	DESA	69493
8062	604	35.29.25.2004	Pagerungan Besar	DESA	69493
8063	604	35.29.25.2005	Pagerungan Kecil	DESA	69493
8064	604	35.29.25.2006	Saseel	DESA	69493
8065	604	35.29.25.2007	Sapeken	DESA	69493
8066	604	35.29.25.2008	Sabunten	DESA	69493
8067	604	35.29.25.2009	Paliat	DESA	69493
8068	604	35.29.25.2010	Sadulang	DESA	69493
8069	604	35.29.25.2011	Saur Saebus	DESA	69493
8070	605	35.29.26.2001	Patean	DESA	69451
8071	605	35.29.26.2002	Babbalan	DESA	69451
8072	605	35.29.26.2003	Gedungan	DESA	69451
8073	605	35.29.26.2004	Gunggung	DESA	69451
8074	605	35.29.26.2005	Batuan	DESA	69451
8075	605	35.29.26.2006	Torbang	DESA	69451
8076	605	35.29.26.2007	Gelugur	DESA	69451
8077	606	35.29.27.2001	Saobi	DESA	69490
8078	606	35.29.27.2002	Kangayan	DESA	69490
8079	606	35.29.27.2003	Torjek	DESA	69490
8080	606	35.29.27.2004	Cangkramaan	DESA	69490
8081	606	35.29.27.2005	Tembayangan	DESA	69490
8082	606	35.29.27.2006	Batuputih	DESA	69490
8083	606	35.29.27.2007	Daandung	DESA	69490
8084	606	35.29.27.2008	Timur Jang-Jang	DESA	69490
8085	606	35.29.27.2009	Jukong-jukong	DESA	69490
8086	607	35.71.01.1001	Bandar Lor	KELURAHAN	64114
8087	607	35.71.01.1002	Bandar Kidul	KELURAHAN	64118
8088	607	35.71.01.1003	Banjarmlati	KELURAHAN	64119
8089	607	35.71.01.1004	Pojok	KELURAHAN	64115
8090	607	35.71.01.1005	Sukorame	KELURAHAN	64114
8091	607	35.71.01.1006	Bujel	KELURAHAN	64119
8092	607	35.71.01.1007	Gayam	KELURAHAN	64113
8093	607	35.71.01.1008	Mrican	KELURAHAN	64111
8094	607	35.71.01.1009	Dermo	KELURAHAN	64111
8095	607	35.71.01.1010	Ngampel	KELURAHAN	64112
8096	607	35.71.01.1011	Mojoroto	KELURAHAN	64112
8097	607	35.71.01.1012	Campurejo	KELURAHAN	64116
8098	607	35.71.01.1013	Lirboyo	KELURAHAN	64117
8099	607	35.71.01.1014	Tamanan	KELURAHAN	64116
8100	608	35.71.02.1001	Semampir	KELURAHAN	64121
8101	608	35.71.02.1002	Balowerti	KELURAHAN	64129
8102	608	35.71.02.1003	Dandangan	KELURAHAN	64122
8103	608	35.71.02.1004	Ngadirejo	KELURAHAN	64122
8104	608	35.71.02.1005	Kampung Dalem	KELURAHAN	64126
8105	608	35.71.02.1006	Setonopande	KELURAHAN	64129
8106	608	35.71.02.1007	Ringinanom	KELURAHAN	64129
8107	608	35.71.02.1008	Pakelan	KELURAHAN	64123
8108	608	35.71.02.1009	Setonogedong	KELURAHAN	64129
8109	608	35.71.02.1010	Kemasan	KELURAHAN	64125
8110	608	35.71.02.1011	Jagalan	KELURAHAN	64125
8111	608	35.71.02.1012	Banjaran	KELURAHAN	64124
8112	608	35.71.02.1013	Kaliombo	KELURAHAN	64126
8113	608	35.71.02.1014	Ngronggo	KELURAHAN	64127
8114	608	35.71.02.1015	Manisrenggo	KELURAHAN	64128
8115	608	35.71.02.1016	Pocanan	KELURAHAN	64123
8116	608	35.71.02.1017	Rejomulyo	KELURAHAN	64129
8117	609	35.71.03.1001	Bangsal	KELURAHAN	64131
8118	609	35.71.03.1002	Pakunden	KELURAHAN	64132
8119	609	35.71.03.1003	Tosaren	KELURAHAN	64133
8120	609	35.71.03.1004	Jamsaren	KELURAHAN	64132
8121	609	35.71.03.1005	Singonegaran	KELURAHAN	64132
8122	609	35.71.03.1006	Blabak	KELURAHAN	64135
8123	609	35.71.03.1007	Betet	KELURAHAN	64134
8124	609	35.71.03.1008	Tinalan	KELURAHAN	64132
8125	609	35.71.03.1009	Bawang	KELURAHAN	64136
8126	609	35.71.03.1010	Ngletih	KELURAHAN	64137
8127	609	35.71.03.1011	Tempurejo	KELURAHAN	64138
8128	609	35.71.03.1012	Ketami	KELURAHAN	64139
8129	609	35.71.03.1013	Pesantren	KELURAHAN	64131
8130	609	35.71.03.1014	Banaran	KELURAHAN	64133
8131	609	35.71.03.1015	Burengan	KELURAHAN	64131
8132	610	35.72.01.1001	Kepanjenkidul	KELURAHAN	66117
8133	610	35.72.01.1002	Ngadirejo	KELURAHAN	66114
8134	610	35.72.01.1003	Sentul	KELURAHAN	66113
8135	610	35.72.01.1004	Kauman	KELURAHAN	66117
8136	610	35.72.01.1005	Tanggung	KELURAHAN	66115
8137	610	35.72.01.1006	Bendo	KELURAHAN	66116
8138	610	35.72.01.1007	Kepanjenlor	KELURAHAN	66117
8139	611	35.72.02.1001	Pakunden	KELURAHAN	66122
8140	611	35.72.02.1002	Blitar	KELURAHAN	66126
8141	611	35.72.02.1003	Tlumpu	KELURAHAN	66124
8142	611	35.72.02.1004	Turi	KELURAHAN	66126
8143	611	35.72.02.1005	Karangsari	KELURAHAN	66125
8144	611	35.72.02.1006	Sukorejo	KELURAHAN	66121
8145	611	35.72.02.1007	Tanjungsari	KELURAHAN	66126
8146	612	35.72.03.1001	Gedog	KELURAHAN	66137
8147	612	35.72.03.1002	Plosokerep	KELURAHAN	66134
8148	612	35.72.03.1003	Klampok	KELURAHAN	66136
8149	612	35.72.03.1004	Sananwetan	KELURAHAN	66137
8150	612	35.72.03.1005	Rembang	KELURAHAN	66135
8151	612	35.72.03.1006	Karangtengah	KELURAHAN	66137
8152	612	35.72.03.1007	Bendogerit	KELURAHAN	66133
8153	613	35.73.01.1001	Balearjosari	KELURAHAN	65126
8154	613	35.73.01.1002	Arjosari	KELURAHAN	65126
8155	613	35.73.01.1003	Polowijen	KELURAHAN	65126
8156	613	35.73.01.1004	Purwodadi	KELURAHAN	65125
8157	613	35.73.01.1005	Blimbing	KELURAHAN	65125
8158	613	35.73.01.1006	Pandanwangi	KELURAHAN	65124
8159	613	35.73.01.1007	Purwantoro	KELURAHAN	65122
8160	613	35.73.01.1008	Bunulrejo	KELURAHAN	65123
8161	613	35.73.01.1009	Kesatrian	KELURAHAN	65121
8162	613	35.73.01.1010	Polehan	KELURAHAN	65121
8163	613	35.73.01.1011	Jodipan	KELURAHAN	65137
8164	614	35.73.02.1001	Klojen	KELURAHAN	65111
8165	614	35.73.02.1002	Rampalcelaket	KELURAHAN	65111
8166	614	35.73.02.1003	Samaan	KELURAHAN	65112
8167	614	35.73.02.1004	Kiduldalem	KELURAHAN	65119
8168	614	35.73.02.1005	Sukoharjo	KELURAHAN	65118
8169	614	35.73.02.1006	Kasin	KELURAHAN	65117
8170	614	35.73.02.1007	Kauman	KELURAHAN	65119
8171	614	35.73.02.1008	Oro-oro Dowo	KELURAHAN	65119
8172	614	35.73.02.1009	Bareng	KELURAHAN	65116
8173	614	35.73.02.1010	Gading Kasri	KELURAHAN	65115
8174	614	35.73.02.1011	Penanggungan	KELURAHAN	65113
8175	615	35.73.03.1001	Kotalama	KELURAHAN	65136
8176	615	35.73.03.1002	Mergosono	KELURAHAN	65134
8177	615	35.73.03.1003	Bumiayu	KELURAHAN	65135
8178	615	35.73.03.1004	Wonokoyo	KELURAHAN	65135
8179	615	35.73.03.1005	Buring	KELURAHAN	65136
8180	615	35.73.03.1006	Kedungkandang	KELURAHAN	65137
8181	615	35.73.03.1007	Lesanpuro	KELURAHAN	65138
8182	615	35.73.03.1008	Sawojajar	KELURAHAN	65139
8183	615	35.73.03.1009	Madyopuro	KELURAHAN	65139
8184	615	35.73.03.1010	Cemorokandang	KELURAHAN	65138
8185	615	35.73.03.1011	Arjowinangun	KELURAHAN	65132
8186	615	35.73.03.1012	Tlogowaru	KELURAHAN	65133
8187	616	35.73.04.1001	Ciptomulyo	KELURAHAN	65148
8188	616	35.73.04.1002	Gadang	KELURAHAN	65149
8189	616	35.73.04.1003	Kebonsari	KELURAHAN	65149
8190	616	35.73.04.1004	Bandungrejosari	KELURAHAN	65148
8191	616	35.73.04.1005	Sukun	KELURAHAN	65147
8192	616	35.73.04.1006	Tanjungrejo	KELURAHAN	65147
8193	616	35.73.04.1007	Pisangcandi	KELURAHAN	65146
8194	616	35.73.04.1008	Bandulan	KELURAHAN	65146
8195	616	35.73.04.1009	Karangbesuki	KELURAHAN	65149
8196	616	35.73.04.1010	Mulyorejo	KELURAHAN	65147
8197	616	35.73.04.1011	Bakalankrajan	KELURAHAN	65148
8198	617	35.73.05.1001	Tunggulwulung	KELURAHAN	65143
8199	617	35.73.05.1002	Merjosari	KELURAHAN	65144
8200	617	35.73.05.1003	Tlogomas	KELURAHAN	65144
8201	617	35.73.05.1004	Dinoyo	KELURAHAN	65144
8202	617	35.73.05.1005	Sumbersari	KELURAHAN	65145
8203	617	35.73.05.1006	Ketawanggede	KELURAHAN	65145
8204	617	35.73.05.1007	Jatimulyo	KELURAHAN	65141
8205	617	35.73.05.1008	Tunjungsekar	KELURAHAN	65142
8206	617	35.73.05.1009	Mojolangu	KELURAHAN	65142
8207	617	35.73.05.1010	Tulusrejo	KELURAHAN	65141
8208	617	35.73.05.1011	Lowokwaru	KELURAHAN	65141
8209	617	35.73.05.1012	Tasik Madu	KELURAHAN	65143
8210	618	35.74.01.1001	Ketapang	KELURAHAN	67222
8211	618	35.74.01.1002	Triwung Lor	KELURAHAN	67223
8212	618	35.74.01.1003	Triwung Kidul	KELURAHAN	67224
8213	618	35.74.01.1007	Pohsangit Kidul	KELURAHAN	67226
8214	618	35.74.01.1008	Kademangan	KELURAHAN	67225
8215	618	35.74.01.1009	Pilang	KELURAHAN	67221
8216	619	35.74.02.1001	Jrebeng Kidul	KELURAHAN	67233
8217	619	35.74.02.1002	Pakistaji	KELURAHAN	67239
8218	619	35.74.02.1003	Kedunggaleng	KELURAHAN	67239
8219	619	35.74.02.1005	Kedung Asem	KELURAHAN	67236
8220	619	35.74.02.1006	Sumber Taman	KELURAHAN	67237
8221	619	35.74.02.1007	Wonoasih	KELURAHAN	67232
8222	620	35.74.03.1001	Mayangan	KELURAHAN	67218
8223	620	35.74.03.1002	Mangunharjo	KELURAHAN	67217
8224	620	35.74.03.1004	Jati	KELURAHAN	67217
8225	620	35.74.03.1007	Sukabumi	KELURAHAN	67219
8226	620	35.74.03.1010	Wiroborang	KELURAHAN	67216
8227	621	35.74.04.1001	Tisnonegaran	KELURAHAN	67211
8228	621	35.74.04.1002	Sukoharjo	KELURAHAN	67215
8229	621	35.74.04.1003	Kanigaran	KELURAHAN	67213
8230	621	35.74.04.1004	Kebonsari Wetan	KELURAHAN	67214
8231	621	35.74.04.1005	Curahgrinting	KELURAHAN	67212
8232	621	35.74.04.1006	Kebonsari Kulon	KELURAHAN	67214
8233	622	35.74.05.1001	Jrebeng Kulon	KELURAHAN	67229
8234	622	35.74.05.1002	Kareng Lor	KELURAHAN	67228
8235	622	35.74.05.1003	Sumber Wetan	KELURAHAN	67227
8236	622	35.74.05.1004	Jrebeng Lor	KELURAHAN	67238
8237	622	35.74.05.1005	Kedopok	KELURAHAN	67231
8238	622	35.74.05.1006	Jrebeng Wetan	KELURAHAN	67239
8239	623	35.75.01.1001	Karangketug	KELURAHAN	67135
8240	623	35.75.01.1002	Gentong	KELURAHAN	67139
8241	623	35.75.01.1003	Sebani	KELURAHAN	67139
8242	623	35.75.01.1004	Petahunan	KELURAHAN	67136
8243	623	35.75.01.1005	Bukir	KELURAHAN	67138
8244	623	35.75.01.1006	Randusari	KELURAHAN	67136
8245	623	35.75.01.1007	Krapyakrejo	KELURAHAN	67137
8246	623	35.75.01.1009	Gadingrejo	KELURAHAN	67134
8247	624	35.75.02.1001	Pohjentrek	KELURAHAN	67171
8248	624	35.75.02.1002	Wirogunan	KELURAHAN	67118
8249	624	35.75.02.1003	Tembokrejo	KELURAHAN	67118
8250	624	35.75.02.1004	Purutrejo	KELURAHAN	67117
8251	624	35.75.02.1005	Kebonagung	KELURAHAN	67116
8252	624	35.75.02.1006	Purworejo	KELURAHAN	67115
8253	624	35.75.02.1011	Sekargadung	KELURAHAN	67127
8254	625	35.75.03.1001	Blandongan	KELURAHAN	67128
8255	625	35.75.03.1002	Kepel	KELURAHAN	67129
8256	625	35.75.03.1003	Tapa'an	KELURAHAN	67129
8257	625	35.75.03.1005	Bakalan	KELURAHAN	67128
8258	625	35.75.03.1006	Krampyangan	KELURAHAN	67127
8259	625	35.75.03.1009	Bugul Kidul	KELURAHAN	67129
8260	626	35.75.04.1001	Karanganyar	KELURAHAN	67131
8261	626	35.75.04.1002	Tamba'an	KELURAHAN	67133
8262	626	35.75.04.1003	Trajeng	KELURAHAN	67132
8263	626	35.75.04.1004	Bangilan	KELURAHAN	67111
8264	626	35.75.04.1005	Kebonsari	KELURAHAN	67114
8265	626	35.75.04.1006	Mayangan	KELURAHAN	67112
8266	626	35.75.04.1007	Ngemplakrejo	KELURAHAN	67113
8267	626	35.75.04.1008	Petamanan	KELURAHAN	67126
8268	626	35.75.04.1009	Pekuncen	KELURAHAN	67126
8269	626	35.75.04.1010	Bugul Lor	KELURAHAN	67129
8270	626	35.75.04.1011	Kandangsapi	KELURAHAN	67125
8271	626	35.75.04.1012	Panggungrejo	KELURAHAN	67124
8272	626	35.75.04.1013	Mandaranrejo	KELURAHAN	67123
8273	627	35.76.01.1003	Mentikan	KELURAHAN	61323
8274	627	35.76.01.1004	Kauman	KELURAHAN	61324
8275	627	35.76.01.1005	Pulorejo	KELURAHAN	61325
8276	627	35.76.01.1006	Prajuritkulon	KELURAHAN	61326
8277	627	35.76.01.1007	Surodinawan	KELURAHAN	61328
8278	627	35.76.01.1008	Blooto	KELURAHAN	61327
8279	628	35.76.02.1001	Gununggedangan	KELURAHAN	61315
8280	628	35.76.02.1003	Magersari	KELURAHAN	61318
8281	628	35.76.02.1004	Gedongan	KELURAHAN	61319
8282	628	35.76.02.1008	Balongsari	KELURAHAN	61314
8283	628	35.76.02.1009	Kedundung	KELURAHAN	61316
8284	628	35.76.02.1010	Wates	KELURAHAN	61317
8285	629	35.76.03.1001	Kranggan	KELURAHAN	61321
8286	629	35.76.03.1002	Miji	KELURAHAN	61322
8287	629	35.76.03.1003	Meri	KELURAHAN	61315
8288	629	35.76.03.1004	Jagalan	KELURAHAN	61313
8289	629	35.76.03.1005	Sentanan	KELURAHAN	61312
8290	629	35.76.03.1006	Purwotengah	KELURAHAN	61311
8291	630	35.77.01.1001	Oro-oro Ombo	KELURAHAN	63119
8292	630	35.77.01.1002	Sukosari	KELURAHAN	63119
8293	630	35.77.01.1003	Klegen	KELURAHAN	63117
8294	630	35.77.01.1004	Rejomulyo	KELURAHAN	63111
8295	630	35.77.01.1005	Pilangbango	KELURAHAN	63119
8296	630	35.77.01.1006	Tawangrejo	KELURAHAN	63113
8297	630	35.77.01.1007	Kanigoro	KELURAHAN	63118
8298	630	35.77.01.1008	Kartoharjo	KELURAHAN	63117
8299	630	35.77.01.1009	Kelun	KELURAHAN	63112
8300	631	35.77.02.1001	Manguharjo	KELURAHAN	63127
8301	631	35.77.02.1002	Sogaten	KELURAHAN	63129
8302	631	35.77.02.1003	Patihan	KELURAHAN	63123
8303	631	35.77.02.1004	Ngegong	KELURAHAN	63125
8304	631	35.77.02.1005	Winongo	KELURAHAN	63126
8305	631	35.77.02.1006	Madiun Lor	KELURAHAN	63122
8306	631	35.77.02.1007	Pangongangan	KELURAHAN	63121
8307	631	35.77.02.1008	Nambangan Lor	KELURAHAN	63129
8308	631	35.77.02.1009	Nambangan Kidul	KELURAHAN	63128
8309	632	35.77.03.1001	Mojorejo	KELURAHAN	63139
8310	632	35.77.03.1002	Pandean	KELURAHAN	63133
8311	632	35.77.03.1003	Banjarejo	KELURAHAN	63137
8312	632	35.77.03.1004	Kuncen	KELURAHAN	63135
8313	632	35.77.03.1005	Manisrejo	KELURAHAN	63138
8314	632	35.77.03.1006	Kejuron	KELURAHAN	63132
8315	632	35.77.03.1007	Josenan	KELURAHAN	63134
8316	632	35.77.03.1008	Demangan	KELURAHAN	63136
8317	632	35.77.03.1009	Taman	KELURAHAN	63131
8318	633	35.78.01.1001	Karang Pilang	KELURAHAN	60221
8319	633	35.78.01.1002	Kebraon	KELURAHAN	60222
8320	633	35.78.01.1003	Kedurus	KELURAHAN	60223
8321	633	35.78.01.1004	Waru Gunung	KELURAHAN	60221
8322	634	35.78.02.1001	Sidosermo	KELURAHAN	60239
8323	634	35.78.02.1002	Bendul Merisi	KELURAHAN	60239
8324	634	35.78.02.1003	Margorejo	KELURAHAN	60238
8325	634	35.78.02.1004	Jemur Wonosari	KELURAHAN	60237
8326	634	35.78.02.1005	Siwalankerto	KELURAHAN	60236
8327	635	35.78.03.1001	Kalirungkut	KELURAHAN	60293
8328	635	35.78.03.1002	Rungkut Kidul	KELURAHAN	60293
8329	635	35.78.03.1003	Kedung Baruk	KELURAHAN	60298
8330	635	35.78.03.1004	Penjaringansari	KELURAHAN	60297
8331	635	35.78.03.1005	Wonorejo	KELURAHAN	60296
8332	635	35.78.03.1006	Medokan Ayu	KELURAHAN	60295
8333	636	35.78.04.1001	Wonokromo	KELURAHAN	60243
8334	636	35.78.04.1002	Jagir	KELURAHAN	60244
8335	636	35.78.04.1003	Ngagel	KELURAHAN	60246
8336	636	35.78.04.1004	Ngagel Rejo	KELURAHAN	60245
8337	636	35.78.04.1005	Darmo	KELURAHAN	60241
8338	636	35.78.04.1006	Sawunggaling	KELURAHAN	60242
8339	637	35.78.05.1001	Tegalsari	KELURAHAN	60262
8340	637	35.78.05.1002	Dr. Soetomo	KELURAHAN	60264
8341	637	35.78.05.1003	Kedungdoro	KELURAHAN	60261
8342	637	35.78.05.1004	Keputran	KELURAHAN	60265
8343	637	35.78.05.1005	Wonorejo	KELURAHAN	60263
8344	638	35.78.06.1001	Petemon	KELURAHAN	60252
8345	638	35.78.06.1002	Sawahan	KELURAHAN	60251
8346	638	35.78.06.1003	Banyu Urip	KELURAHAN	60254
8347	638	35.78.06.1004	Putat Jaya	KELURAHAN	60255
8348	638	35.78.06.1005	Kupang Krajan	KELURAHAN	60253
8349	638	35.78.06.1006	Pakis	KELURAHAN	60256
8350	639	35.78.07.1001	Embong Kaliasin	KELURAHAN	60271
8351	639	35.78.07.1002	Genteng	KELURAHAN	60275
8352	639	35.78.07.1003	Kapasari	KELURAHAN	60273
8353	639	35.78.07.1004	Ketabang	KELURAHAN	60272
8354	639	35.78.07.1005	Peneleh	KELURAHAN	60274
8355	640	35.78.08.1001	Gubeng	KELURAHAN	60281
8356	640	35.78.08.1002	Mojo	KELURAHAN	60285
8357	640	35.78.08.1003	Airlangga	KELURAHAN	60286
8358	640	35.78.08.1004	Kertajaya	KELURAHAN	60282
8359	640	35.78.08.1005	Baratajaya	KELURAHAN	60284
8360	640	35.78.08.1006	Pucang Sewu	KELURAHAN	60283
8361	641	35.78.09.1001	Keputih	KELURAHAN	60111
8362	641	35.78.09.1002	Gebang Putih	KELURAHAN	60117
8363	641	35.78.09.1003	Klampis Ngasem	KELURAHAN	60117
8364	641	35.78.09.1004	Menur Pumpungan	KELURAHAN	60118
8365	641	35.78.09.1005	Nginden Jangkungan	KELURAHAN	60118
8366	641	35.78.09.1006	Semolowaru	KELURAHAN	60119
8367	641	35.78.09.1007	Medokan Semampir	KELURAHAN	60119
8368	642	35.78.10.1001	Tambaksari	KELURAHAN	60136
8369	642	35.78.10.1002	Ploso	KELURAHAN	60133
8370	642	35.78.10.1003	Gading	KELURAHAN	60134
8371	642	35.78.10.1004	Pacarkembang	KELURAHAN	60132
8372	642	35.78.10.1005	Rangkah	KELURAHAN	60135
8373	642	35.78.10.1006	Pacarkeling	KELURAHAN	60131
8374	642	35.78.10.1007	Kapasmadya Baru	KELURAHAN	60137
8375	642	35.78.10.1008	Dukuh Setro	KELURAHAN	60138
8376	643	35.78.11.1001	Simokerto	KELURAHAN	60143
8377	643	35.78.11.1002	Kapasan	KELURAHAN	60141
8378	643	35.78.11.1003	Sidodadi	KELURAHAN	60145
8379	643	35.78.11.1004	Simolawang	KELURAHAN	60144
8380	643	35.78.11.1005	Tambakrejo	KELURAHAN	60142
8381	644	35.78.12.1001	Bongkaran	KELURAHAN	60161
8382	644	35.78.12.1002	Nyamplungan	KELURAHAN	60162
8383	644	35.78.12.1003	Krembangan Utara	KELURAHAN	60163
8384	644	35.78.12.1006	Tanjung Perak	KELURAHAN	60164
8385	645	35.78.13.1001	Alun-alun Contong	KELURAHAN	60174
8386	645	35.78.13.1002	Bubutan	KELURAHAN	60174
8387	645	35.78.13.1003	Gundih	KELURAHAN	60172
8388	645	35.78.13.1004	Jepara	KELURAHAN	60171
8389	645	35.78.13.1005	Tembok Dukuh	KELURAHAN	60173
8390	646	35.78.14.1002	Tandes	KELURAHAN	60187
8391	646	35.78.14.1006	Karang Poh	KELURAHAN	60186
8392	646	35.78.14.1007	Balongsari	KELURAHAN	60186
8393	646	35.78.14.1009	Manukan Kulon	KELURAHAN	60185
8394	646	35.78.14.1011	Manukan Wetan	KELURAHAN	60184
8395	646	35.78.14.1012	Banjar Sugihan	KELURAHAN	60185
8396	647	35.78.15.1001	Krembangan Selatan	KELURAHAN	60175
8397	647	35.78.15.1002	Kemayoran	KELURAHAN	60176
8398	647	35.78.15.1003	Perak Barat	KELURAHAN	60177
8399	647	35.78.15.1004	Dupak	KELURAHAN	60179
8400	647	35.78.15.1005	Morokrembangan	KELURAHAN	60178
8401	648	35.78.16.1001	Ampel	KELURAHAN	60151
8402	648	35.78.16.1002	Pegirian	KELURAHAN	60153
8403	648	35.78.16.1003	Wonokusumo	KELURAHAN	60154
8404	648	35.78.16.1004	Ujung	KELURAHAN	60155
8405	648	35.78.16.1005	Sidotopo	KELURAHAN	60152
8406	649	35.78.17.1001	Tanah Kali Kedinding	KELURAHAN	60129
8407	649	35.78.17.1002	Sidotopo Wetan	KELURAHAN	60128
8408	649	35.78.17.1003	Bulak Banteng	KELURAHAN	60127
8409	649	35.78.17.1004	Tambak Wedi	KELURAHAN	60126
8410	650	35.78.18.1001	Bangkingan	KELURAHAN	60214
8411	650	35.78.18.1002	Jeruk	KELURAHAN	60212
8412	650	35.78.18.1003	Lakarsantri	KELURAHAN	60211
8413	650	35.78.18.1004	Lidah kulon	KELURAHAN	60213
8414	650	35.78.18.1005	Lidah Wetan	KELURAHAN	60213
8415	650	35.78.18.1006	Sumurwelut	KELURAHAN	60215
8416	651	35.78.19.1001	Kandangan	KELURAHAN	60199
8417	651	35.78.19.1003	Sememi	KELURAHAN	60198
8418	651	35.78.19.1004	Tambak Oso Wilangun	KELURAHAN	60191
8419	651	35.78.19.1005	Romokalisari	KELURAHAN	60192
8420	652	35.78.20.1001	Wiyung	KELURAHAN	60228
8421	652	35.78.20.1002	Jajar Tunggal	KELURAHAN	60229
8422	652	35.78.20.1003	Babatan	KELURAHAN	60227
8423	652	35.78.20.1004	Balas Klumprik	KELURAHAN	60222
8424	653	35.78.21.1001	Dukuh Pakis	KELURAHAN	60225
8425	653	35.78.21.1002	Dukuh Kupang	KELURAHAN	60225
8426	653	35.78.21.1003	Gunung Sari	KELURAHAN	60224
8427	653	35.78.21.1004	Pradah Kalikendal	KELURAHAN	60226
8428	654	35.78.22.1001	Gayungan	KELURAHAN	60235
8429	654	35.78.22.1002	Menanggal	KELURAHAN	60234
8430	654	35.78.22.1003	Dukuh Menanggal	KELURAHAN	60234
8431	654	35.78.22.1004	Ketintang	KELURAHAN	60231
8432	655	35.78.23.1001	Jambangan	KELURAHAN	60232
8433	655	35.78.23.1002	Karah	KELURAHAN	60232
8434	655	35.78.23.1003	Kebonsari	KELURAHAN	60233
8435	655	35.78.23.1004	Pagesangan	KELURAHAN	60233
8436	656	35.78.24.1001	Kutisari	KELURAHAN	60291
8437	656	35.78.24.1002	Kendangsari	KELURAHAN	60292
8438	656	35.78.24.1003	Tenggilis Mejoyo	KELURAHAN	60292
8439	656	35.78.24.1004	Panjang Jiwo	KELURAHAN	60299
8440	657	35.78.25.1001	Gunung Anyar	KELURAHAN	60294
8441	657	35.78.25.1002	Rungkut Tengah	KELURAHAN	60293
8442	657	35.78.25.1003	Rungkut Menanggal	KELURAHAN	60293
8443	657	35.78.25.1004	Gunung Anyar Tambak	KELURAHAN	60294
8444	658	35.78.26.1001	Mulyorejo	KELURAHAN	60115
8445	658	35.78.26.1002	Manyar Sabrangan	KELURAHAN	60116
8446	658	35.78.26.1003	Kejawan Putih Tambak	KELURAHAN	60112
8447	658	35.78.26.1004	Kalisari	KELURAHAN	60112
8448	658	35.78.26.1005	Dukuh Sutorejo	KELURAHAN	60113
8449	658	35.78.26.1006	Kalijudan	KELURAHAN	60114
8450	659	35.78.27.1001	Sukomanunggal	KELURAHAN	60188
8451	659	35.78.27.1002	Tanjungsari	KELURAHAN	60187
8452	659	35.78.27.1003	Sonokwijenan	KELURAHAN	60189
8453	659	35.78.27.1004	Putat Gede	KELURAHAN	60189
8454	659	35.78.27.1005	Simomulyo	KELURAHAN	60281
8455	659	35.78.27.1006	Simomulyo Baru	KELURAHAN	60281
8456	660	35.78.28.1001	Asem Rowo	KELURAHAN	60182
8457	660	35.78.28.1002	Genting Kalianak	KELURAHAN	60183
8458	660	35.78.28.1005	Tambak Sarioso	KELURAHAN	60184
8459	661	35.78.29.1001	Kedung Cowek	KELURAHAN	60125
8460	661	35.78.29.1003	Kenjeran	KELURAHAN	60123
8461	661	35.78.29.1004	Bulak	KELURAHAN	60124
8462	661	35.78.29.1005	Sukolilo Baru	KELURAHAN	60122
8463	662	35.78.30.1001	Pakal	KELURAHAN	60196
8464	662	35.78.30.1002	Babat Jerawat	KELURAHAN	60197
8465	662	35.78.30.1004	Sumber Rejo	KELURAHAN	60192
8466	662	35.78.30.1005	Benowo	KELURAHAN	60195
8467	663	35.78.31.1001	Sambikerep	KELURAHAN	60217
8468	663	35.78.31.1002	Made	KELURAHAN	60219
8469	663	35.78.31.1003	Beringin	KELURAHAN	60218
8470	663	35.78.31.1004	Lontar	KELURAHAN	60216
8471	664	35.79.01.1001	Temas	KELURAHAN	65315
8472	664	35.79.01.1002	Ngaglik	KELURAHAN	65311
8473	664	35.79.01.1003	Songgokerto	KELURAHAN	65312
8474	664	35.79.01.1004	Sisir	KELURAHAN	65314
8475	664	35.79.01.2005	Sumberejo	DESA	65318
8476	664	35.79.01.2006	Oro-oro Ombo	DESA	65316
8477	664	35.79.01.2007	Sidomulyo	DESA	65317
8478	664	35.79.01.2008	Pesanggrahan	DESA	65313
8479	665	35.79.02.2001	Punten	DESA	65338
8480	665	35.79.02.2002	Gunungsari	DESA	65337
8481	665	35.79.02.2003	Tulungrejo	DESA	65336
8482	665	35.79.02.2004	Sumbergondo	DESA	65335
8483	665	35.79.02.2005	Pandanrejo	DESA	65332
8484	665	35.79.02.2006	Bumiaji	DESA	65331
8485	665	35.79.02.2007	Giripurno	DESA	65333
8486	665	35.79.02.2008	Bulukerto	DESA	65334
8487	665	35.79.02.2009	Sumberbrantas	DESA	65338
8488	666	35.79.03.1001	Dadaprejo	KELURAHAN	65323
8489	666	35.79.03.2002	Beji	DESA	65326
8490	666	35.79.03.2003	Junrejo	DESA	65321
8491	666	35.79.03.2004	Tlekung	DESA	65327
8492	666	35.79.03.2005	Mojorejo	DESA	65322
8493	666	35.79.03.2006	Pendem	DESA	65324
8494	666	35.79.03.2007	Torongrejo	DESA	65325
\.


ALTER TABLE public.villages ENABLE TRIGGER ALL;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.users DISABLE TRIGGER ALL;

COPY public.users (id, employee_code, username, password_hash, full_name, nik, phone, email, station, role, created_at, is_active, avatar_url, hub_id, token_version, failed_attempts, locked_until, city_id, district_id, village_id, street_address, rt, rw, postal_code, vehicle_type, vehicle_model_id, vehicle_year, plate_number, sim_number, doc_ktp_url, doc_sim_url, doc_stnk_url, doc_selfie_url, review_status, review_note, reviewed_by, reviewed_at, birth_place, birth_date, gender, address_domicile, department, job_title, employment_status, join_date, contract_end_date, education_last, emergency_contact_name, emergency_contact_relation, emergency_contact_phone, npwp, bpjs_kes, bpjs_tk, bank_name, bank_account, bank_holder, doc_ijazah_url, doc_skck_url, doc_contract_url, doc_bank_book_url) FROM stdin;
38	KUR-0007	kurir_van1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Slamet Riyadi	3578041007890016	081330110006	slamet.riyadi@lacakin.id	DC Rungkut, Surabaya	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0007-avatar.jpg	32	1	0	\N	37	633	8318	Jl. Rungkut Kidul Industri No. 9, Surabaya	001	002	60221	Mobil Van / Blind Van	18	2021	L 9012 CD	890735780667	/uploads/seed-docs/KUR-0007-ktp.jpg	/uploads/seed-docs/KUR-0007-sim.jpg	/uploads/seed-docs/KUR-0007-stnk.jpg	/uploads/seed-docs/KUR-0007-selfie.jpg	approved	\N	1	2026-10-29 14:37:46.693791+00	Surabaya	1989-07-10	L	Jl. Rungkut Kidul Industri No. 9, Surabaya	Line-Haul dan Van	Kurir Mobil Van Surabaya	PKWTT	2021-09-01	\N	SMK Otomotif	Sumarni	Istri	081330990006	42.666.777.6-615.000	0001458890206	210014589206	BCA	0887766554	Slamet Riyadi	/uploads/seed-docs/KUR-0007-ijazah.jpg	/uploads/seed-docs/KUR-0007-skck.jpg	/uploads/seed-docs/KUR-0007-contract.jpg	/uploads/seed-docs/KUR-0007-bank-book.jpg
44	KUR-0013	calon_kurir3	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Dodi Firmansyah	3573031911950023	081330220003	dodi.firmansyah@gmail.com	Hub Kurir Malang Kota	kurir	2026-11-24 02:08:06.036198+00	f	/uploads/seed-avatars/KUR-0013-avatar.jpg	20	1	0	\N	32	613	8153	Jl. Gajayana No. 12, Lowokwaru, Malang	003	005	65126	Sepeda Motor	9	2020	N 4019 MN	951135730333	/uploads/seed-docs/KUR-0013-ktp.jpg	/uploads/seed-docs/KUR-0013-sim.jpg	/uploads/seed-docs/KUR-0013-stnk.jpg	/uploads/seed-docs/KUR-0013-selfie.jpg	revision	Foto SIM C buram dan masa berlaku STNK perlu diperbarui dengan foto yang lebih jelas.	1	2026-11-23 02:08:06.036198+00	Malang	1995-11-19	L	Jl. Gajayana No. 12, Lowokwaru, Malang	Last-Mile Delivery	Calon Kurir Motor	PKWT	2026-11-22	\N	SMK TKJ	Risma	Istri	081330880003	\N	\N	\N	BRI	005101008899501	Dodi Firmansyah	/uploads/seed-docs/KUR-0013-ijazah.jpg	/uploads/seed-docs/KUR-0013-skck.jpg	/uploads/seed-docs/KUR-0013-contract.jpg	/uploads/seed-docs/KUR-0013-bank-book.jpg
46	KUR-0015	calon_kurir5	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Galih Permana	3525122802930025	081330220005	galih.permana@gmail.com	Loket Gresik Kota	kurir	2026-11-24 02:08:06.036198+00	f	/uploads/seed-avatars/KUR-0015-avatar.jpg	14	1	0	\N	25	517	6740	Jl. Dr. Wahidin Sudirohusodo No. 50, Gresik	003	005	61155	Pick Up / Box	23	2013	W 9102 QR	930235250555	/uploads/seed-docs/KUR-0015-ktp.jpg	/uploads/seed-docs/KUR-0015-sim.jpg	/uploads/seed-docs/KUR-0015-stnk.jpg	/uploads/seed-docs/KUR-0015-selfie.jpg	rejected	Tahun kendaraan (2013) berada di bawah batas minimal operasional LacakIn (2015).	1	2026-11-23 02:08:06.036198+00	Gresik	1993-02-28	L	Jl. Dr. Wahidin Sudirohusodo No. 50, Gresik	Kargo dan Armada Berat	Calon Kurir Pick Up	PKWT	2026-11-20	\N	SMK Otomotif	Wati	Istri	081330880005	\N	\N	\N	BCA	0883322110	Galih Permana	/uploads/seed-docs/KUR-0015-ijazah.jpg	/uploads/seed-docs/KUR-0015-skck.jpg	/uploads/seed-docs/KUR-0015-contract.jpg	/uploads/seed-docs/KUR-0015-bank-book.jpg
2	ADM-0001	admin	pbkdf2_sha256$120000$729f3e7bd09862f2f142086cafd4d20c$f56d423b8c585f596b34ebe4117eaeb05392ec6ab28346333418857eb8610337	Admin Operasional	3578010101920002	081100000002	admin@lacakin.id	DC Rungkut, Surabaya	admin	2026-11-15 22:35:02.4184+00	t	/uploads/seed-avatars/ADM-0001-avatar.jpg	32	1	0	\N	37	633	8318	Jl. Ahmad Yani No. 101, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/ADM-0001-ktp.jpg	\N	\N	\N	approved	\N	\N	\N	Sidoarjo	1991-05-20	L	Jl. Ahmad Yani No. 101, Surabaya	Operasional Pusat	Admin Operasional	PKWTT	2021-02-01	\N	S1 Manajemen	Surya Adi	Kakak	081230009002	35.100.002.2-615.000	0001000000002	200010000002	Mandiri	1410001002001	Admin Operasional	/uploads/seed-docs/ADM-0001-ijazah.jpg	/uploads/seed-docs/ADM-0001-skck.jpg	/uploads/seed-docs/ADM-0001-contract.jpg	/uploads/seed-docs/ADM-0001-bank-book.jpg
1	SUP-0001	superadmin	pbkdf2_sha256$120000$29ee52c0537c844e84b9709f891c01b1$978c78f6a3505ef09ae726faaaaa9e2b50b2cb5cb80554615c4d7c81b2fd5955	Superadmin Infrastruktur	3578010101900001	081100000001	superadmin@lacakin.id	DC Rungkut, Surabaya	superadmin	2026-11-15 22:35:02.4184+00	t	/uploads/seed-avatars/SUP-0001-avatar.jpg	32	1	0	\N	37	633	8318	Jl. Rungkut Industri Raya No. 1, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/SUP-0001-ktp.jpg	\N	\N	\N	approved	\N	\N	\N	Surabaya	1988-01-15	L	Jl. Rungkut Industri Raya No. 1, Surabaya	Infrastruktur dan TI	Superadmin Infrastruktur	PKWTT	2020-01-01	\N	S1 Teknik Informatika	Ratna Dewi	Istri	081230009001	35.100.001.1-615.000	0001000000001	200010000001	BCA	0880001001	Superadmin Infrastruktur	/uploads/seed-docs/SUP-0001-ijazah.jpg	/uploads/seed-docs/SUP-0001-skck.jpg	/uploads/seed-docs/SUP-0001-contract.jpg	/uploads/seed-docs/SUP-0001-bank-book.jpg
3	SPV-0001	supervisor	pbkdf2_sha256$120000$f9a428a52b30e494bd0ac914903da0c1$8209eb7545791b3027d5791ea0797e5113940b87211e6cf871722449ce5cd1d7	Supervisor Monitoring	3578010101930003	081100000003	supervisor@lacakin.id	DC Rungkut, Surabaya	supervisor	2026-11-15 22:35:02.4184+00	t	/uploads/seed-avatars/SPV-0001-avatar.jpg	32	7	0	\N	37	633	8318	Jl. Jemursari No. 45, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/SPV-0001-ktp.jpg	\N	\N	\N	approved	\N	\N	\N	Malang	1992-08-12	L	Jl. Jemursari No. 45, Surabaya	Monitoring dan Kualitas	Supervisor Monitoring	PKWTT	2021-07-01	\N	S1 Teknik Industri	Ningsih	Istri	081230009003	35.100.003.3-615.000	0001000000003	200010000003	BRI	009801000300501	Supervisor Monitoring	/uploads/seed-docs/SPV-0001-ijazah.jpg	/uploads/seed-docs/SPV-0001-skck.jpg	/uploads/seed-docs/SPV-0001-contract.jpg	/uploads/seed-docs/SPV-0001-bank-book.jpg
40	KUR-0009	kurir_box1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Joko Susilo	3578092509880018	081330110008	joko.susilo@lacakin.id	Terminal Kargo Tanjung Perak	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0009-avatar.jpg	31	1	0	\N	37	633	8318	Jl. Perak Barat No. 88, Surabaya	001	002	60221	Pick Up / Box	28	2020	L 9411 GH	880935780889	/uploads/seed-docs/KUR-0009-ktp.jpg	/uploads/seed-docs/KUR-0009-sim.jpg	/uploads/seed-docs/KUR-0009-stnk.jpg	/uploads/seed-docs/KUR-0009-selfie.jpg	approved	\N	1	2026-10-24 14:37:46.693791+00	Gresik	1988-09-25	L	Jl. Perak Barat No. 88, Surabaya	Kargo dan Armada Berat	Kurir Mobil Box Tanjung Perak	PKWTT	2020-11-01	\N	SMA IPA	Kartini	Istri	081330990008	40.888.999.8-613.000	0001458890208	200014589208	BRI	009801009911501	Joko Susilo	/uploads/seed-docs/KUR-0009-ijazah.jpg	/uploads/seed-docs/KUR-0009-skck.jpg	/uploads/seed-docs/KUR-0009-contract.jpg	/uploads/seed-docs/KUR-0009-bank-book.jpg
45	KUR-0014	calon_kurir4	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Ilham Maulana	3578100304990024	081330220004	ilham.maulana@gmail.com	Hub Kurir Surabaya Utara	kurir	2026-11-24 02:08:06.036198+00	f	/uploads/seed-avatars/KUR-0014-avatar.jpg	26	1	0	\N	37	633	8318	Jl. Pogot Baru No. 9, Kenjeran, Surabaya	003	005	60221	Sepeda Motor	1	2021	L 3877 OP	990435780444	/uploads/seed-docs/KUR-0014-ktp.jpg	/uploads/seed-docs/KUR-0014-sim.jpg	/uploads/seed-docs/KUR-0014-stnk.jpg	/uploads/seed-docs/KUR-0014-selfie.jpg	revision	Mohon unggah ulang swafoto dengan e-KTP asli tanpa terpotong.	1	2026-11-23 02:08:06.036198+00	Surabaya	1999-04-03	L	Jl. Pogot Baru No. 9, Kenjeran, Surabaya	Last-Mile Delivery	Calon Kurir Motor	PKWT	2026-11-23	\N	SMA IPA	Hasan	Ayah	081330880004	\N	\N	\N	BNI	0778899001	Ilham Maulana	/uploads/seed-docs/KUR-0014-ijazah.jpg	/uploads/seed-docs/KUR-0014-skck.jpg	/uploads/seed-docs/KUR-0014-contract.jpg	/uploads/seed-docs/KUR-0014-bank-book.jpg
27	SPV-0003	spv_mlg	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Citra Dewi Lestari	3573026107930004	081234002002	citra.lestari@lacakin.id	Hub Regional Singosari, Malang	supervisor	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/SPV-0003-avatar.jpg	1	1	0	\N	7	115	1500	Jl. Perusahaan Raya No. 25, Singosari, Malang	001	002	65167	\N	\N	\N	\N	\N	/uploads/seed-docs/SPV-0003-ktp.jpg	\N	\N	\N	approved	\N	1	2026-09-09 14:37:46.693791+00	Malang	1993-07-21	P	Jl. Perusahaan Raya No. 25, Singosari, Malang	Distribusi Malang	Supervisor Hub Malang	PKWTT	2022-02-01	\N	S1 Administrasi Bisnis	Andi Lestari	Suami	081234009004	44.550.221.9-652.000	0001458890126	220014589015	BNI	0321456789	Citra Dewi Lestari	/uploads/seed-docs/SPV-0003-ijazah.jpg	/uploads/seed-docs/SPV-0003-skck.jpg	/uploads/seed-docs/SPV-0003-contract.jpg	/uploads/seed-docs/SPV-0003-bank-book.jpg
52	KUR-0016	ammarrrr	pbkdf2_sha256$260000$abc2d6e27e169c8450ecaf3993d35110$a47aa4295245ca95eade268640f2a83f043aafeadd3607b043f43210faf4d4f9	Ammar	6302062908050004	081264736839	apinkatebe@gmail.com	DC Rungkut, Surabaya	kurir	2026-11-26 18:11:58.300167+00	f	/uploads/seed-avatars/KUR-0016-avatar.jpg	32	2	0	\N	32	613	8162	Jl. Rungkut Industri Raya No. 12, Surabaya	003	005	65121	Sepeda Motor	\N	2023	\N	\N	/uploads/seed-docs/KUR-0016-ktp.jpg	/uploads/seed-docs/KUR-0016-sim.jpg	/uploads/seed-docs/KUR-0016-stnk.jpg	/uploads/seed-docs/KUR-0016-selfie.jpg	rejected	Data dan dokumen sedang ditinjau. Pastikan seluruh 5 poin checklist terpenuhi sebelum menyetujui.	1	2026-11-26 18:33:25.180272+00	Surabaya	1999-08-17	L	Jl. Rungkut Industri Raya No. 12, Surabaya	\N	\N	PKWTT	\N	\N	SMA/SMK	Keluarga Ammar	Orang Tua	081234560052	\N	\N	\N	BCA	8290000052	Ammar	/uploads/seed-docs/KUR-0016-ijazah.jpg	/uploads/seed-docs/KUR-0016-skck.jpg	/uploads/seed-docs/KUR-0016-contract.jpg	/uploads/seed-docs/KUR-0016-bank-book.jpg
25	ADM-0003	admin_ops2	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Nadia Kusuma	3573045508940002	081234001002	nadia.kusuma@lacakin.id	Hub Regional Singosari, Malang	admin	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/ADM-0003-avatar.jpg	1	1	0	\N	7	115	1500	Jl. Soekarno Hatta No. 42, Lowokwaru, Malang	001	002	65167	\N	\N	\N	\N	\N	/uploads/seed-docs/ADM-0003-ktp.jpg	\N	\N	\N	approved	\N	1	2026-10-09 14:37:46.693791+00	Malang	1994-08-15	P	Jl. Soekarno Hatta No. 42, Lowokwaru, Malang	Operasional Regional	Admin Operasional Malang Raya	PKWTT	2023-01-10	\N	S1 Teknik Industri	Bambang Kusuma	Ayah	081234009002	48.210.442.1-652.000	0001458890124	230014589013	Mandiri	1440012345601	Nadia Kusuma	/uploads/seed-docs/ADM-0003-ijazah.jpg	/uploads/seed-docs/ADM-0003-skck.jpg	/uploads/seed-docs/ADM-0003-contract.jpg	/uploads/seed-docs/ADM-0003-bank-book.jpg
28	SPV-0004	spv_jbr	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Hendra Wijaya	3509191109910005	081234002003	hendra.wijaya@lacakin.id	Hub Regional Jember	supervisor	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/SPV-0004-avatar.jpg	3	1	0	\N	9	169	2095	Jl. Kalimantan No. 88, Sumbersari, Jember	001	002	68168	\N	\N	\N	\N	\N	/uploads/seed-docs/SPV-0004-ktp.jpg	\N	\N	\N	approved	\N	1	2026-10-04 14:37:46.693791+00	Jember	1991-09-11	L	Jl. Kalimantan No. 88, Sumbersari, Jember	Distribusi Tapal Kuda	Supervisor Hub Jember	PKWTT	2022-08-01	\N	D4 Manajemen Transportasi	Rini Wijaya	Istri	081234009005	46.770.331.8-626.000	0001458890127	220014589016	BCA	0241234567	Hendra Wijaya	/uploads/seed-docs/SPV-0004-ijazah.jpg	/uploads/seed-docs/SPV-0004-skck.jpg	/uploads/seed-docs/SPV-0004-contract.jpg	/uploads/seed-docs/SPV-0004-bank-book.jpg
41	KUR-0010	kurir_box2	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Wahyu Utomo	3507180803920019	081330110009	wahyu.utomo@lacakin.id	Hub Regional Singosari, Malang	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0010-avatar.jpg	1	1	0	\N	7	115	1500	Jl. Raya Randuagung No. 40, Singosari, Malang	001	002	65167	Pick Up / Box	30	2022	N 8145 IJ	920335070990	/uploads/seed-docs/KUR-0010-ktp.jpg	/uploads/seed-docs/KUR-0010-sim.jpg	/uploads/seed-docs/KUR-0010-stnk.jpg	/uploads/seed-docs/KUR-0010-selfie.jpg	approved	\N	1	2026-11-04 14:37:46.693791+00	Malang	1992-03-08	L	Jl. Raya Randuagung No. 40, Singosari, Malang	Kargo dan Armada Berat	Kurir Mobil Box Malang	PKWTT	2022-10-01	\N	SMK Teknik Mesin	Suryani	Istri	081330990009	47.999.111.9-652.000	0001458890209	220014589209	BNI	0667788990	Wahyu Utomo	/uploads/seed-docs/KUR-0010-ijazah.jpg	/uploads/seed-docs/KUR-0010-skck.jpg	/uploads/seed-docs/KUR-0010-contract.jpg	/uploads/seed-docs/KUR-0010-bank-book.jpg
30	OPR-0003	op_sda	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Dimas Saputra	3515080911960007	081234003002	dimas.saputra@lacakin.id	Loket Sidoarjo Kota	operator	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/OPR-0003-avatar.jpg	9	1	0	\N	15	313	3610	Perum Taman Pinang Indah Blok C4, Sidoarjo	001	002	61265	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0003-ktp.jpg	\N	\N	\N	approved	\N	1	2026-10-26 14:37:46.693791+00	Sidoarjo	1996-11-09	L	Perum Taman Pinang Indah Blok C4, Sidoarjo	Pelayanan Loket	Operator Loket Sidoarjo	PKWT	2024-01-15	\N	SMA IPS	Sutrisno	Ayah	081234009007	52.330.774.2-603.000	0001458890129	240014589018	BRI	008601003456502	Dimas Saputra	/uploads/seed-docs/OPR-0003-ijazah.jpg	/uploads/seed-docs/OPR-0003-skck.jpg	/uploads/seed-docs/OPR-0003-contract.jpg	/uploads/seed-docs/OPR-0003-bank-book.jpg
33	KUR-0002	kurir_mtr1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Agus Setiawan	3578010506940011	081330110001	agus.setiawan@lacakin.id	Hub Kurir Surabaya Selatan	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0002-avatar.jpg	27	1	0	\N	37	633	8318	Jl. Wonokromo Tengah No. 21, Surabaya	001	002	60221	Sepeda Motor	2	2021	L 4521 AB	940635780112	/uploads/seed-docs/KUR-0002-ktp.jpg	/uploads/seed-docs/KUR-0002-sim.jpg	/uploads/seed-docs/KUR-0002-stnk.jpg	/uploads/seed-docs/KUR-0002-selfie.jpg	approved	Data dan dokumen lengkap. Kendaraan sesuai dengan ketentuan. Siap untuk disetujui.	2	2026-11-23 16:07:07.71711+00	Surabaya	1994-06-05	L	Jl. Wonokromo Tengah No. 21, Surabaya	Last-Mile Delivery	Kurir Motor Surabaya Selatan	PKWT	2023-04-10	\N	SMK Otomotif	Siti Nurhaliza	Istri	081330990001	54.111.222.1-609.000	0001458890201	230014589201	BRI	009801004561501	Agus Setiawan	/uploads/seed-docs/KUR-0002-ijazah.jpg	/uploads/seed-docs/KUR-0002-skck.jpg	/uploads/seed-docs/KUR-0002-contract.jpg	/uploads/seed-docs/KUR-0002-bank-book.jpg
35	KUR-0004	kurir_mtr3	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Eko Wahyudi	3515132201950013	081330110003	eko.wahyudi@lacakin.id	Hub Kurir Sidoarjo	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0004-avatar.jpg	8	1	0	\N	15	313	3610	Jl. Raya Waru No. 55, Sidoarjo	001	002	61265	Sepeda Motor	1	2020	W 3309 PQ	950135150334	/uploads/seed-docs/KUR-0004-ktp.jpg	/uploads/seed-docs/KUR-0004-sim.jpg	/uploads/seed-docs/KUR-0004-stnk.jpg	/uploads/seed-docs/KUR-0004-selfie.jpg	approved	\N	1	2026-11-08 14:37:46.693791+00	Sidoarjo	1995-01-22	L	Jl. Raya Waru No. 55, Sidoarjo	Last-Mile Delivery	Kurir Motor Sidoarjo	PKWT	2023-11-01	\N	SMK TKJ	Lestari	Istri	081330990003	56.333.444.3-603.000	0001458890203	230014589203	Mandiri	1410077889901	Eko Wahyudi	/uploads/seed-docs/KUR-0004-ijazah.jpg	/uploads/seed-docs/KUR-0004-skck.jpg	/uploads/seed-docs/KUR-0004-contract.jpg	/uploads/seed-docs/KUR-0004-bank-book.jpg
36	KUR-0005	kurir_mtr4	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Rizky Ramadhan	3573010312970014	081330110004	rizky.ramadhan@lacakin.id	Hub Kurir Malang Kota	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0005-avatar.jpg	20	1	0	\N	32	613	8153	Jl. Bendungan Sutami No. 19, Malang	001	002	65126	Sepeda Motor	3	2023	N 5412 KL	971235730445	/uploads/seed-docs/KUR-0005-ktp.jpg	/uploads/seed-docs/KUR-0005-sim.jpg	/uploads/seed-docs/KUR-0005-stnk.jpg	/uploads/seed-docs/KUR-0005-selfie.jpg	approved	\N	1	2026-11-11 14:37:46.693791+00	Malang	1997-12-03	L	Jl. Bendungan Sutami No. 19, Malang	Last-Mile Delivery	Kurir Motor Malang Kota	PKWT	2024-02-01	\N	SMA IPA	Hadi	Ayah	081330990004	57.444.555.4-652.000	0001458890204	240014589204	BNI	0556677889	Rizky Ramadhan	/uploads/seed-docs/KUR-0005-ijazah.jpg	/uploads/seed-docs/KUR-0005-skck.jpg	/uploads/seed-docs/KUR-0005-contract.jpg	/uploads/seed-docs/KUR-0005-bank-book.jpg
37	KUR-0006	kurir_mtr5	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Taufik Hidayat	3571022704960015	081330110005	taufik.hidayat@lacakin.id	Hub Regional Kediri	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0006-avatar.jpg	19	1	0	\N	30	607	8086	Jl. Ahmad Yani No. 72, Kediri	001	002	64114	Sepeda Motor	12	2022	AG 2910 MN	960435710556	/uploads/seed-docs/KUR-0006-ktp.jpg	/uploads/seed-docs/KUR-0006-sim.jpg	/uploads/seed-docs/KUR-0006-stnk.jpg	/uploads/seed-docs/KUR-0006-selfie.jpg	approved	\N	1	2026-11-13 14:37:46.693791+00	Kediri	1996-04-27	L	Jl. Ahmad Yani No. 72, Kediri	Last-Mile Delivery	Kurir Motor Kediri	PKWT	2024-04-15	\N	SMK Pemasaran	Mulyani	Ibu	081330990005	58.555.666.5-622.000	0001458890205	240014589205	BRI	003301007788501	Taufik Hidayat	/uploads/seed-docs/KUR-0006-ijazah.jpg	/uploads/seed-docs/KUR-0006-skck.jpg	/uploads/seed-docs/KUR-0006-contract.jpg	/uploads/seed-docs/KUR-0006-bank-book.jpg
5	KUR-0001	kurir	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Kurir Lapangan	3578010101950005	081100000005	kurir@lacakin.id	Hub Kurir Surabaya Selatan	kurir	2026-11-15 22:35:02.4184+00	t	/uploads/seed-avatars/KUR-0001-avatar.jpg	27	1	0	\N	37	633	8318	Jl. Ketintang Baru No. 14, Surabaya	001	002	60221	Sepeda Motor	1	2021	L 2104 XY	950435780001	/uploads/seed-docs/KUR-0001-ktp.jpg	/uploads/seed-docs/KUR-0001-sim.jpg	/uploads/seed-docs/KUR-0001-stnk.jpg	/uploads/seed-docs/KUR-0001-selfie.jpg	approved	Data dan dokumen lengkap. Kendaraan sesuai dengan ketentuan. Siap untuk disetujui.	2	2026-11-23 14:27:56.452569+00	Surabaya	1995-04-22	L	Jl. Ketintang Baru No. 14, Surabaya	Last-Mile Delivery	Kurir Lapangan	PKWTT	2023-01-15	\N	SMK Otomotif	Yuniarti	Istri	081230009005	35.100.005.5-609.000	0001000000005	200010000005	BCA	0880005005	Kurir Lapangan	/uploads/seed-docs/KUR-0001-ijazah.jpg	/uploads/seed-docs/KUR-0001-skck.jpg	/uploads/seed-docs/KUR-0001-contract.jpg	/uploads/seed-docs/KUR-0001-bank-book.jpg
31	OPR-0004	op_mlg	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Rina Oktaviani	3573056210980008	081234003003	rina.oktaviani@lacakin.id	Loket Lowokwaru, Malang	operator	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/OPR-0004-avatar.jpg	21	1	0	\N	32	613	8153	Jl. MT Haryono Gg. 8 No. 14, Malang	001	002	65126	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0004-ktp.jpg	\N	\N	\N	approved	\N	1	2026-10-29 14:37:46.693791+00	Batu	1998-10-22	P	Jl. MT Haryono Gg. 8 No. 14, Malang	Pelayanan Loket	Operator Loket Malang	PKWT	2024-03-01	\N	SMK Akuntansi	Yanti	Ibu	081234009008	53.440.665.3-652.000	0001458890130	240014589019	BCA	0119876543	Rina Oktaviani	/uploads/seed-docs/OPR-0004-ijazah.jpg	/uploads/seed-docs/OPR-0004-skck.jpg	/uploads/seed-docs/OPR-0004-contract.jpg	/uploads/seed-docs/OPR-0004-bank-book.jpg
34	KUR-0003	kurir_mtr2	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Bayu Krisna	3578111408960012	081330110002	bayu.krisna@lacakin.id	Hub Kurir Surabaya Utara	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0003-avatar.jpg	26	1	0	\N	37	633	8318	Jl. Kenjeran No. 102, Surabaya	001	002	60221	Sepeda Motor	9	2022	L 6188 XY	960835780223	/uploads/seed-docs/KUR-0003-ktp.jpg	/uploads/seed-docs/KUR-0003-sim.jpg	/uploads/seed-docs/KUR-0003-stnk.jpg	/uploads/seed-docs/KUR-0003-selfie.jpg	approved	\N	1	2026-11-05 14:37:46.693791+00	Surabaya	1996-08-14	L	Jl. Kenjeran No. 102, Surabaya	Last-Mile Delivery	Kurir Motor Surabaya Utara	PKWT	2023-07-01	\N	SMA IPS	Endang	Ibu	081330990002	55.222.333.2-613.000	0001458890202	230014589202	BCA	0885544331	Bayu Krisna	/uploads/seed-docs/KUR-0003-ijazah.jpg	/uploads/seed-docs/KUR-0003-skck.jpg	/uploads/seed-docs/KUR-0003-contract.jpg	/uploads/seed-docs/KUR-0003-bank-book.jpg
42	KUR-0011	calon_kurir1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Bagas Adriansyah	3578061405980021	081330220001	bagas.adriansyah@gmail.com	Hub Kurir Surabaya Selatan	kurir	2026-11-24 02:08:06.036198+00	f	/uploads/seed-avatars/KUR-0011-avatar.jpg	27	1	0	\N	37	633	8318	Jl. Karah Agung No. 18, Jambangan, Surabaya	003	005	60221	Sepeda Motor	2	2022	L 5120 GH	980535780111	/uploads/seed-docs/KUR-0011-ktp.jpg	/uploads/seed-docs/KUR-0011-sim.jpg	/uploads/seed-docs/KUR-0011-stnk.jpg	/uploads/seed-docs/KUR-0011-selfie.jpg	pending	\N	\N	\N	Surabaya	1998-05-14	L	Jl. Karah Agung No. 18, Jambangan, Surabaya	Last-Mile Delivery	Calon Kurir Motor	PKWT	2026-11-24	\N	SMK Otomotif	Suharto	Ayah	081330880001	\N	\N	\N	BCA	0884433221	Bagas Adriansyah	/uploads/seed-docs/KUR-0011-ijazah.jpg	/uploads/seed-docs/KUR-0011-skck.jpg	/uploads/seed-docs/KUR-0011-contract.jpg	/uploads/seed-docs/KUR-0011-bank-book.jpg
47	OPR-0006	op_jbr	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Nanda Putri Rahayu	3509195204000031	081234003006	nanda.rahayu@lacakin.id	Loket Jember Kota	operator	2026-11-24 02:11:52.24268+00	t	/uploads/seed-avatars/OPR-0006-avatar.jpg	2	1	0	\N	9	169	2095	Jl. Gajah Mada No. 115, Jember	002	004	68131	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0006-ktp.jpg	\N	\N	\N	approved	\N	1	2026-11-10 02:11:52.24268+00	Jember	2000-04-12	P	Jl. Gajah Mada No. 115, Jember	Pelayanan Loket	Operator Loket Jember	PKWT	2025-02-01	2027-02-01	D3 Manajemen Pemasaran	Slamet	Ayah	081234009011	59.101.202.3-626.000	0001458890301	250014589301	BCA	0249988771	Nanda Putri Rahayu	/uploads/seed-docs/OPR-0006-ijazah.jpg	/uploads/seed-docs/OPR-0006-skck.jpg	/uploads/seed-docs/OPR-0006-contract.jpg	/uploads/seed-docs/OPR-0006-bank-book.jpg
24	ADM-0002	admin_ops1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Raka Pratama	3578021204920001	081234001001	raka.pratama@lacakin.id	DC Rungkut, Surabaya	admin	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/ADM-0002-avatar.jpg	32	1	0	\N	37	633	8318	Jl. Rungkut Asri Timur No. 18, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/ADM-0002-ktp.jpg	\N	\N	\N	approved	\N	1	2026-09-24 14:37:46.693791+00	Surabaya	1992-04-12	L	Jl. Rungkut Asri Timur No. 18, Surabaya	Operasional Pusat	Admin Operasional Wilayah	PKWTT	2022-03-01	\N	S1 Manajemen Logistik	Dewi Pratama	Istri	081234009001	45.120.331.2-615.000	0001458890123	220014589012	BCA	0881234501	Raka Pratama	/uploads/seed-docs/ADM-0002-ijazah.jpg	/uploads/seed-docs/ADM-0002-skck.jpg	/uploads/seed-docs/ADM-0002-contract.jpg	/uploads/seed-docs/ADM-0002-bank-book.jpg
49	SPV-0005	spv_kdr	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Yusuf Hidayatullah	3571010506890033	081234002005	yusuf.hidayatullah@lacakin.id	Hub Regional Kediri	supervisor	2026-11-24 02:11:52.24268+00	t	/uploads/seed-avatars/SPV-0005-avatar.jpg	19	1	0	\N	30	607	8086	Jl. Dhoho No. 60, Kota Kediri	003	001	64121	\N	\N	\N	\N	\N	/uploads/seed-docs/SPV-0005-ktp.jpg	\N	\N	\N	approved	\N	1	2026-10-15 02:11:52.24268+00	Kediri	1989-06-05	L	Jl. Dhoho No. 60, Kota Kediri	Distribusi Matraman	Supervisor Hub Kediri	PKWTT	2021-11-01	\N	S1 Teknik Logistik	Farida	Istri	081234009013	41.222.333.4-622.000	0001458890303	210014589303	Mandiri	1710055443322	Yusuf Hidayatullah	/uploads/seed-docs/SPV-0005-ijazah.jpg	/uploads/seed-docs/SPV-0005-skck.jpg	/uploads/seed-docs/SPV-0005-contract.jpg	/uploads/seed-docs/SPV-0005-bank-book.jpg
26	SPV-0002	spv_sby	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Budi Santoso	3578051903900003	081234002001	budi.santoso@lacakin.id	DC Rungkut, Surabaya	supervisor	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/SPV-0002-avatar.jpg	32	1	0	\N	37	633	8318	Jl. Kutisari Indah Utara No. 7, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/SPV-0002-ktp.jpg	\N	\N	\N	approved	\N	1	2026-08-25 14:37:46.693791+00	Sidoarjo	1990-03-19	L	Jl. Kutisari Indah Utara No. 7, Surabaya	Distribusi Surabaya	Supervisor Hub Surabaya	PKWTT	2021-06-15	\N	S1 Sistem Informasi	Sri Wahyuni	Istri	081234009003	39.880.112.4-615.000	0001458890125	210014589014	BRI	009801002345501	Budi Santoso	/uploads/seed-docs/SPV-0002-ijazah.jpg	/uploads/seed-docs/SPV-0002-skck.jpg	/uploads/seed-docs/SPV-0002-contract.jpg	/uploads/seed-docs/SPV-0002-bank-book.jpg
29	OPR-0002	op_gubeng	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Siti Aminah	3578085402970006	081234003001	siti.aminah@lacakin.id	Loket Gubeng, Surabaya	operator	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/OPR-0002-avatar.jpg	30	1	0	\N	37	633	8318	Jl. Dharmawangsa Dalam No. 11, Gubeng, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0002-ktp.jpg	\N	\N	\N	approved	\N	1	2026-10-24 14:37:46.693791+00	Surabaya	1997-02-14	P	Jl. Dharmawangsa Dalam No. 11, Gubeng, Surabaya	Pelayanan Loket	Operator Loket Gubeng	PKWTT	2023-05-01	\N	D3 Administrasi Perkantoran	Ahmad Fauzi	Kakak	081234009006	51.120.883.1-606.000	0001458890128	230014589017	Mandiri	1420098765432	Siti Aminah	/uploads/seed-docs/OPR-0002-ijazah.jpg	/uploads/seed-docs/OPR-0002-skck.jpg	/uploads/seed-docs/OPR-0002-contract.jpg	/uploads/seed-docs/OPR-0002-bank-book.jpg
39	KUR-0008	kurir_van2	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Hendro Wibowo	3515071802910017	081330110007	hendro.wibowo@lacakin.id	Hub Kurir Sidoarjo	kurir	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/KUR-0008-avatar.jpg	8	1	0	\N	15	313	3610	Jl. Gedangan Permai Blok B12, Sidoarjo	001	002	61265	Mobil Van / Blind Van	19	2020	W 8821 EF	910235150778	/uploads/seed-docs/KUR-0008-ktp.jpg	/uploads/seed-docs/KUR-0008-sim.jpg	/uploads/seed-docs/KUR-0008-stnk.jpg	/uploads/seed-docs/KUR-0008-selfie.jpg	approved	\N	1	2026-11-01 14:37:46.693791+00	Sidoarjo	1991-02-18	L	Jl. Gedangan Permai Blok B12, Sidoarjo	Line-Haul dan Van	Kurir Mobil Van Sidoarjo	PKWTT	2022-05-01	\N	SMA IPS	Ratna	Istri	081330990007	43.777.888.7-603.000	0001458890207	220014589207	Mandiri	1410099112233	Hendro Wibowo	/uploads/seed-docs/KUR-0008-ijazah.jpg	/uploads/seed-docs/KUR-0008-skck.jpg	/uploads/seed-docs/KUR-0008-contract.jpg	/uploads/seed-docs/KUR-0008-bank-book.jpg
43	KUR-0012	calon_kurir2	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Rendy Kurniawan	3515092208970022	081330220002	rendy.kurniawan@gmail.com	Hub Kurir Sidoarjo	kurir	2026-11-24 02:08:06.036198+00	f	/uploads/seed-avatars/KUR-0012-avatar.jpg	8	1	0	\N	15	313	3610	Jl. Pahlawan No. 74, Sidoarjo	003	005	61265	Mobil Van / Blind Van	18	2021	W 8412 KL	970835150222	/uploads/seed-docs/KUR-0012-ktp.jpg	/uploads/seed-docs/KUR-0012-sim.jpg	/uploads/seed-docs/KUR-0012-stnk.jpg	/uploads/seed-docs/KUR-0012-selfie.jpg	pending	\N	\N	\N	Sidoarjo	1997-08-22	L	Jl. Pahlawan No. 74, Sidoarjo	Line-Haul dan Van	Calon Kurir Van	PKWT	2026-11-24	\N	SMA IPS	Mardiana	Ibu	081330880002	\N	\N	\N	Mandiri	1410088776655	Rendy Kurniawan	/uploads/seed-docs/KUR-0012-ijazah.jpg	/uploads/seed-docs/KUR-0012-skck.jpg	/uploads/seed-docs/KUR-0012-contract.jpg	/uploads/seed-docs/KUR-0012-bank-book.jpg
4	OPR-0001	operator	pbkdf2_sha256$120000$5c4a1aac4f1b23017ff8795558ed9174$9884123b1355aa46d0131c3e8baa25c93907dd3b17a7531491d1e26aafa7045e	Operator Gudang	3578010101940004	081100000004	operator@lacakin.id	DC Rungkut, Surabaya	operator	2026-11-15 22:35:02.4184+00	t	/uploads/seed-avatars/OPR-0001-avatar.jpg	32	3	3	\N	37	633	8318	Jl. Kali Rungkut No. 28, Surabaya	001	002	60221	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0001-ktp.jpg	\N	\N	\N	approved	\N	\N	\N	Surabaya	1996-03-10	L	Jl. Kali Rungkut No. 28, Surabaya	Gudang dan Sortir	Operator Gudang	PKWTT	2022-04-01	\N	SMA IPA	Sudirman	Ayah	081230009004	35.100.004.4-615.000	0001000000004	200010000004	BNI	0321000400	Operator Gudang	/uploads/seed-docs/OPR-0001-ijazah.jpg	/uploads/seed-docs/OPR-0001-skck.jpg	/uploads/seed-docs/OPR-0001-contract.jpg	/uploads/seed-docs/OPR-0001-bank-book.jpg
32	OPR-0005	op_kdr	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Fajar Nugroho	3571011805950009	081234003004	fajar.nugroho@lacakin.id	Loket Kediri Kota	operator	2026-11-23 14:37:46.693791+00	t	/uploads/seed-avatars/OPR-0005-avatar.jpg	18	1	0	\N	30	607	8086	Jl. Joyoboyo No. 33, Kota Kediri	001	002	64114	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0005-ktp.jpg	\N	\N	\N	approved	\N	1	2026-11-03 14:37:46.693791+00	Kediri	1995-05-18	L	Jl. Joyoboyo No. 33, Kota Kediri	Gudang dan Sortir	Operator Gudang Kediri	PKWTT	2023-09-01	\N	SMA IPA	Wulandari	Istri	081234009009	50.210.554.4-622.000	0001458890131	230014589020	BNI	0456789123	Fajar Nugroho	/uploads/seed-docs/OPR-0005-ijazah.jpg	/uploads/seed-docs/OPR-0005-skck.jpg	/uploads/seed-docs/OPR-0005-contract.jpg	/uploads/seed-docs/OPR-0005-bank-book.jpg
51	ADM-0004	admin_nonaktif1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Larasati Wulandari	3578056501910035	081234001004	larasati.wulandari@lacakin.id	Loket Wonokromo, Surabaya	admin	2026-11-24 02:11:52.24268+00	f	/uploads/seed-avatars/ADM-0004-avatar.jpg	29	1	0	\N	37	633	8318	Jl. Raya Darmo No. 132, Surabaya	001	005	60241	\N	\N	\N	\N	\N	/uploads/seed-docs/ADM-0004-ktp.jpg	\N	\N	\N	approved	\N	1	2026-05-28 02:11:52.24268+00	Surabaya	1991-01-25	P	Jl. Raya Darmo No. 132, Surabaya	Keuangan dan Administrasi	Admin Administrasi	PKWTT	2021-04-01	\N	S1 Akuntansi	Bima	Suami	081234009015	43.444.555.6-609.000	0001458890305	210014589305	BCA	0881122993	Larasati Wulandari	/uploads/seed-docs/ADM-0004-ijazah.jpg	/uploads/seed-docs/ADM-0004-skck.jpg	/uploads/seed-docs/ADM-0004-contract.jpg	/uploads/seed-docs/ADM-0004-bank-book.jpg
48	OPR-0007	op_magang1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Bagus Prakoso	3578031108030032	081234003007	bagus.prakoso@lacakin.id	Loket Tandes, Surabaya	operator	2026-11-24 02:11:52.24268+00	t	/uploads/seed-avatars/OPR-0007-avatar.jpg	28	1	0	\N	37	633	8318	Jl. Manukan Tama No. 22, Tandes, Surabaya	001	003	60185	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0007-ktp.jpg	\N	\N	\N	approved	\N	1	2026-11-17 02:11:52.24268+00	Surabaya	2003-08-11	L	Jl. Manukan Tama No. 22, Tandes, Surabaya	Gudang dan Sortir	Staf Sortir Magang	MAGANG	2026-09-01	2027-03-01	SMK Teknik Komputer	Sulastri	Ibu	081234009012	91.148.536.4-619.000	0001458890302	260014589302	BRI	009801009876501	Bagus Prakoso	/uploads/seed-docs/OPR-0007-ijazah.jpg	/uploads/seed-docs/OPR-0007-skck.jpg	/uploads/seed-docs/OPR-0007-contract.jpg	/uploads/seed-docs/OPR-0007-bank-book.jpg
50	OPR-0008	op_nonaktif1	pbkdf2_sha256$120000$6263a854f93b6ff3fb04aec4775cebef$7f7487fa56f935f9d75897017a13498d0e40ce113f816405e407fcae94880581	Teguh Santosa	3515081909930034	081234003008	teguh.santosa@lacakin.id	Hub Kurir Sidoarjo	operator	2026-11-24 02:11:52.24268+00	f	/uploads/seed-avatars/OPR-0008-avatar.jpg	8	1	0	\N	15	313	3610	Jl. Diponegoro No. 89, Sidoarjo	004	002	61213	\N	\N	\N	\N	\N	/uploads/seed-docs/OPR-0008-ktp.jpg	\N	\N	\N	approved	\N	1	2026-07-27 02:11:52.24268+00	Sidoarjo	1993-09-19	L	Jl. Diponegoro No. 89, Sidoarjo	Gudang dan Sortir	Operator Gudang Sidoarjo	PKWT	2023-03-01	2025-03-01	SMA IPS	Mariana	Istri	081234009014	49.333.444.5-603.000	0001458890304	230014589304	BNI	0887766112	Teguh Santosa	/uploads/seed-docs/OPR-0008-ijazah.jpg	/uploads/seed-docs/OPR-0008-skck.jpg	/uploads/seed-docs/OPR-0008-contract.jpg	/uploads/seed-docs/OPR-0008-bank-book.jpg
\.


ALTER TABLE public.users ENABLE TRIGGER ALL;

--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.audit_log DISABLE TRIGGER ALL;

COPY public.audit_log (id, actor_id, action, target_type, target_id, before_data, after_data, request_id, ip_address, created_at) FROM stdin;
67	1	PROOF_UPLOADED	proof	948200275b3245b8b416ee565ac4fb82.png	\N	{"mime": "image/png", "sha256": "6b7fa434f92a8b80aab02d9bf1a12e49ffcae424e4013a1c4f68b67e3d2bbcd0", "size_bytes": 70, "shipment_code": "LOG-261123-000026"}	5d151ef27ca2e9503a4b5fb3eee3c5cf	172.24.0.1	2026-11-23 02:58:26.684991+00
68	1	PROOF_UPLOADED	proof	c6db9fbbd6154a2f9776887a11e350f6.png	\N	{"mime": "image/png", "sha256": "6b7fa434f92a8b80aab02d9bf1a12e49ffcae424e4013a1c4f68b67e3d2bbcd0", "size_bytes": 70, "shipment_code": "LOG-261123-000026"}	c475d01d8b1340982001bd6d9a072b02	172.24.0.1	2026-11-23 03:00:29.928805+00
69	2	USER_UPDATED	user	SPV-0001	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": false}	c71e7fccedcf50e67ca342059eaf3e79	172.24.0.1	2026-11-23 03:58:41.503579+00
70	2	USER_UPDATED	user	SPV-0001	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": false}	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	20fbcda874170728aef0bb84aaf05a08	172.24.0.1	2026-11-23 03:58:43.970171+00
71	1	SETTING_UPDATED	system_setting	checkpoint_write	{"key": "checkpoint_write", "enabled": true}	{"key": "checkpoint_write", "enabled": false}	902c0f4ccc38a9e66cdbd8a3e5a6c5ee	172.24.0.1	2026-11-23 04:06:57.48474+00
72	1	SETTING_UPDATED	system_setting	checkpoint_write	{"key": "checkpoint_write", "enabled": false}	{"key": "checkpoint_write", "enabled": true}	8320128f0de5c2635fb7234ab387bf68	172.24.0.1	2026-11-23 04:06:58.351777+00
82	2	USER_UPDATED	user	SPV-0001	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": false}	dfe7e05b383ce77d670fa8a1f1d79b74	172.24.0.1	2026-11-23 12:55:38.078364+00
83	2	USER_UPDATED	user	SPV-0001	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": false}	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	8b49fda9daba895b2b71d9cc81fbd36f	172.24.0.1	2026-11-23 12:55:41.865976+00
84	2	USER_UPDATED	user	OPR-0001	{"role": "operator", "hub_id": null, "station": "DC Cakung, Jakarta Timur", "is_active": true}	{"role": "operator", "hub_id": null, "station": "DC Cakung, Jakarta Timur", "is_active": false}	81abd24ef2681073b33be5919663d7e1	172.24.0.1	2026-11-23 13:39:08.356831+00
85	2	USER_UPDATED	user	OPR-0001	{"role": "operator", "hub_id": null, "station": "DC Cakung, Jakarta Timur", "is_active": false}	{"role": "operator", "hub_id": null, "station": "DC Cakung, Jakarta Timur", "is_active": true}	9930e74965495ab8426abd6d7d782a94	172.24.0.1	2026-11-23 13:39:09.542267+00
86	2	USER_UPDATED	user	SPV-0001	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	{"role": "operator", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	6330e5066ff0251dcfcf784edc3f8dfd	172.24.0.1	2026-11-23 13:45:59.407149+00
87	2	USER_UPDATED	user	SPV-0001	{"role": "operator", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	{"role": "supervisor", "hub_id": null, "station": "DC Rungkut, Surabaya", "is_active": true}	32b34458a4d878857064e9f6aec7224a	172.24.0.1	2026-11-23 13:46:01.644971+00
88	2	COURIER_APPLICATION_APPROVED	user	KUR-0001	{"is_active": true, "review_status": "approved"}	{"is_active": true, "review_note": "Data dan dokumen lengkap. Kendaraan sesuai dengan ketentuan. Siap untuk disetujui.", "review_status": "approved"}	a8b7a8ac3fdfde2077ce3b64a166fc08	172.24.0.1	2026-11-23 13:54:18.700508+00
89	2	COURIER_APPLICATION_APPROVED	user	KUR-0001	{"is_active": true, "review_status": "approved"}	{"is_active": true, "review_note": "Data dan dokumen lengkap. Kendaraan sesuai dengan ketentuan. Siap untuk disetujui.", "review_status": "approved"}	adabac2545aa9250441b5c5bf2ba7793	172.24.0.1	2026-11-23 14:27:56.457536+00
90	2	COURIER_APPLICATION_APPROVED	user	KUR-0002	{"is_active": true, "review_status": "approved"}	{"is_active": true, "review_note": "Data dan dokumen lengkap. Kendaraan sesuai dengan ketentuan. Siap untuk disetujui.", "review_status": "approved"}	cc9261dc8937c357ae72d8650677eb21	172.24.0.1	2026-11-23 14:54:59.215251+00
1	1	ORDER_CREATED	shipment	LCK-REG-261123-000703	\N	{"status": "DITERIMA", "service": "REG", "total_cost": 25000}	36f580e87fa13b927378efa012540d58	172.24.0.1	2026-11-23 02:40:53.029427+00
34	1	ORDER_CREATED	shipment	LCK-REG-261123-000711	\N	{"status": "DITERIMA", "service": "REG", "total_cost": 25000}	59e9f93615fbb4a6e2414d21d123545b	172.24.0.1	2026-11-23 02:57:52.952339+00
73	2	SHIPMENT_SOFT_DELETED	shipment	LCK-KRG-261123-000653	{"code": "LOG-261116-E7C4", "current_status": "SELESAI"}	{"deleted": true}	425b3d95e270c3126f7cfcdf0dc64640	172.24.0.1	2026-11-23 07:11:04.849833+00
74	2	SHIPMENT_SOFT_DELETED	shipment	LCK-SDY-261123-000521	{"code": "LOG-261116-F9Z2", "current_status": "DISIMPAN"}	{"deleted": true}	a3355a796ff1166a39bb03c20d0abcf5	172.24.0.1	2026-11-23 07:22:01.228209+00
75	1	SHIPMENT_SOFT_DELETED	shipment	LCK-EXP-261123-000620	{"code": "LOG-261116-X8Y3", "current_status": "SELESAI"}	{"deleted": true}	b22ed6bbc24ccb3deeef742f5fd305cf	172.24.0.1	2026-11-23 10:43:34.417883+00
76	2	SHIPMENT_SOFT_DELETED	shipment	LCK-EXP-261123-000588	{"code": "LOG-261116-Q3R8", "current_status": "SELESAI"}	{"deleted": true}	fc40a07e928307bdcc8e2bcc4cf5f40e	172.24.0.1	2026-11-23 12:17:07.447233+00
77	2	SHIPMENT_SOFT_DELETED	shipment	LCK-REG-261123-000497	{"code": "LOG-261116-B7Q9", "current_status": "SELESAI"}	{"deleted": true}	99d47868dd839274ecef40439899c377	172.24.0.1	2026-11-23 12:17:11.886473+00
78	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-REG-261123-000711	{"courier_id": null}	{"courier_id": 5, "courier_code": "KUR-0001"}	cf74aef41749f6bfa3a361f9ecf45a21	172.24.0.1	2026-11-23 12:17:25.209839+00
79	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-REG-261123-000703	{"courier_id": null}	{"courier_id": 5, "courier_code": "KUR-0001"}	de2b4460a17359f369edc4cccf30f87d	172.24.0.1	2026-11-23 12:17:31.264878+00
80	2	SHIPMENT_SOFT_DELETED	shipment	LCK-SDY-261123-000646	{"code": "LOG-261116-A5B8", "current_status": "DISIMPAN"}	{"deleted": true}	86ea7bb278cf2f7b9fa3770e470210d5	172.24.0.1	2026-11-23 12:30:07.044876+00
81	2	SHIPMENT_SOFT_DELETED	shipment	LCK-EXP-261123-000547	{"code": "LOG-261116-H8K3", "current_status": "SELESAI"}	{"deleted": true}	6f8475658870e8daa40a876c6c8b8ae9	172.24.0.1	2026-11-23 12:30:10.800953+00
91	2	COURIER_APPLICATION_APPROVED	user	KUR-0002	{"is_active": true, "review_status": "approved"}	{"is_active": true, "review_note": "Data dan dokumen lengkap. Kendaraan sesuai dengan ketentuan. Siap untuk disetujui.", "review_status": "approved"}	bfc903516d912b75bfdda08fdeac68bd	172.24.0.1	2026-11-23 16:07:07.719854+00
92	\N	ORDER_CREATED	shipment	LCK-KRG-261124-000017	\N	{"status": "BOOKED", "service": "KRG", "total_cost": 58000}	82c26bc888a8d171ade4050f004d82cc	172.24.0.1	2026-11-24 06:38:49.483955+00
93	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-KRG-261124-000017	{"courier_id": null}	{"courier_id": 38, "courier_code": "KUR-0007"}	72734da2884333b30763392034f959a4	172.24.0.1	2026-11-24 06:48:12.740007+00
94	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-REG-261122-000423	{"courier_id": null}	{"courier_id": 33, "courier_code": "KUR-0002"}	f370929331d72efebc215ca168dec0af	172.24.0.1	2026-11-24 06:53:01.094862+00
95	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-REG-261122-000423	{"courier_id": 33}	{"courier_id": 36, "courier_code": "KUR-0005"}	847d868c631340e341b260053d7235ff	172.24.0.1	2026-11-24 06:53:14.626056+00
96	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-REG-261122-000415	{"courier_id": null}	{"courier_id": 39, "courier_code": "KUR-0008"}	98f5c79caac5afe1765a6fe1ea5f00ba	172.24.0.1	2026-11-24 06:53:21.474563+00
97	2	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-EXP-261122-000407	{"courier_id": null}	{"courier_id": 36, "courier_code": "KUR-0005"}	e581c9d235d749bd48ccb8ece891c6d4	172.24.0.1	2026-11-24 06:53:41.698116+00
98	2	ORDER_CREATED	shipment	LCK-SDY-261124-000025	\N	{"status": "BOOKED", "service": "SDY", "total_cost": 22500, "assigned_courier_id": 40}	39c955fe8e413f2d4d1ce344d84c0667	172.24.0.1	2026-11-24 07:04:06.090174+00
99	\N	ONLINE_PAYMENT_SIMULATED	shipment	LCK-SDY-261124-000025	\N	{"payment_ref": "PAY-BCA-896255", "payment_method": "Virtual Account BCA", "payment_status": "PAID"}	ed3135efeb6c8c6e91e754e4b077c633	172.24.0.1	2026-11-24 07:04:56.276017+00
100	1	ORDER_CREATED	shipment	LCK-REG-261124-000033	\N	{"status": "BOOKED", "service": "REG", "total_cost": 22000, "assigned_courier_id": null}	74a392bd261154f628e1a659ba444409	172.24.0.1	2026-11-24 07:46:02.279036+00
101	\N	ONLINE_PAYMENT_SIMULATED	shipment	LCK-REG-261124-000033	\N	{"payment_ref": "PAY-QRIS-374633", "payment_method": "QRIS LacakIn", "payment_status": "PAID"}	59363008bf6198d7a23949f42ddabbca	172.24.0.1	2026-11-24 07:46:14.734894+00
102	1	EMPLOYEE_DOC_UPLOADED	user	SPV-0001	\N	{"url": "/uploads/employee-docs/3-ktp-c2465e54-8373-4b48-b4ba-c388bcc9692f.png", "doc_type": "ktp"}	-	\N	2026-11-25 00:12:41.065553+00
103	1	USER_UPDATED	user	SPV-0001	{"role": "supervisor", "hub_id": 32, "station": "DC Rungkut, Surabaya", "is_active": true}	{"role": "supervisor", "hub_id": 32, "station": "DC Rungkut, Surabaya", "is_active": true}	b0258518e24e2b1307bc95eb8344c52d	172.24.0.1	2026-11-25 00:12:43.257152+00
104	52	USER_SELF_REGISTER_PENDING	user	KUR-0016	\N	{"role": "kurir", "is_active": false, "review_status": "pending"}	11a2f2142cef6fc2c9c770f0f709b440	172.24.0.1	2026-11-26 18:11:58.378377+00
105	1	COURIER_APPLICATION_REJECTED	user	KUR-0016	{"is_active": false, "review_status": "pending"}	{"is_active": false, "review_note": "Data dan dokumen sedang ditinjau. Pastikan seluruh 5 poin checklist terpenuhi sebelum menyetujui.", "review_status": "rejected"}	809ab4d1152a1f301e69241e59b7fb1f	172.24.0.1	2026-11-26 18:33:25.185347+00
106	1	ORDER_CREATED	shipment	LCK-REG-261127-000014	\N	{"status": "BOOKED", "service": "REG", "total_cost": 29000, "tariff_snapshot": {"base_price": 9000, "total_cost": 29000, "route_scope": "INTER_CITY", "service_code": "REG", "extra_kg_cost": 0, "shipping_cost": 9000, "insurance_cost": 20000, "insurance_rate": 0.002, "distance_surcharge": 0, "volumetric_divisor": 6000, "chargeable_weight_kg": 1, "pricing_formula_note": "Tarif dasar REG", "estimated_distance_km": 44.1}, "assigned_courier_id": null}	d6f4dec8d8f31c7483e9b37f93e2a862	172.24.0.1	2026-11-26 19:21:46.835536+00
107	\N	ONLINE_PAYMENT_SIMULATED	shipment	LCK-REG-261127-000014	\N	{"payment_ref": "PAY-QRIS-921635", "payment_method": "QRIS LacakIn", "payment_status": "PAID"}	68077b9881802214a67720bc7bb9d119	172.24.0.1	2026-11-26 19:22:01.661516+00
108	1	ORDER_CREATED	shipment	LCK-EXP-261127-000022	\N	{"status": "DITERIMA", "service": "EXP", "total_cost": 17000, "tariff_snapshot": {"base_price": 14500, "total_cost": 17000, "route_scope": "INTER_CITY", "service_code": "EXP", "extra_kg_cost": 0, "shipping_cost": 14500, "insurance_cost": 2500, "insurance_rate": 0.002, "distance_surcharge": 0, "volumetric_divisor": 6000, "chargeable_weight_kg": 1, "pricing_formula_note": "Tarif dasar EXP", "estimated_distance_km": 42.9}, "assigned_courier_id": null}	c0dd6d67bfce26a89d5f4b4029901b8a	172.24.0.1	2026-11-26 19:38:23.320474+00
109	\N	ONLINE_PAYMENT_SIMULATED	shipment	LCK-EXP-261127-000022	\N	{"payment_ref": "PAY-QRIS-905142", "payment_method": "QRIS LacakIn", "payment_status": "PAID"}	d6231a66bc327acc3e31f7b693106c33	172.24.0.1	2026-11-26 19:38:25.168937+00
110	1	SETTING_UPDATED	system_setting	public_tracking	{"key": "public_tracking", "enabled": true}	{"key": "public_tracking", "enabled": false}	6ed2412f9d044f3c147e99affbba6e9d	172.24.0.8	2026-12-07 02:37:00.360198+00
111	1	SETTING_UPDATED	system_setting	public_tracking	{"key": "public_tracking", "enabled": false}	{"key": "public_tracking", "enabled": true}	7e33bb098cc2349de30e5bed57831443	172.24.0.8	2026-12-07 02:37:02.694919+00
112	1	SETTING_UPDATED	system_setting	public_tracking	{"key": "public_tracking", "enabled": true}	{"key": "public_tracking", "enabled": false}	b2e416b3e56eccf1ef8da7c090a74d0f	172.24.0.8	2026-12-07 02:37:06.179679+00
113	1	SETTING_UPDATED	system_setting	public_tracking	{"key": "public_tracking", "enabled": false}	{"key": "public_tracking", "enabled": true}	ed427282722e912e10f0d09b36d8105c	172.24.0.8	2026-12-07 02:43:10.891282+00
114	1	SHIPMENT_COURIER_ASSIGNED	shipment	LCK-EXP-261127-000022	{"courier_id": null}	{"courier_id": 5, "courier_code": "KUR-0001"}	6c1f1339eed2c7952b37ebf4284487ca	172.24.0.8	2026-12-07 05:14:50.758023+00
115	1	ORDER_CREATED	shipment	LCK-EXP-261207-000017	\N	{"status": "DITERIMA", "service": "EXP", "total_cost": 39000, "tariff_snapshot": {"base_price": 24000, "total_cost": 39000, "route_scope": "INTER_CITY", "service_code": "EXP", "extra_kg_cost": 15000, "shipping_cost": 39000, "insurance_cost": 0, "insurance_rate": 0.002, "distance_surcharge": 0, "volumetric_divisor": 6000, "chargeable_weight_kg": 3, "pricing_formula_note": "Tarif dasar EXP", "estimated_distance_km": 93.4}, "assigned_courier_id": null}	54acfa4a8a3a47bfc2a70d454de8a526	172.19.0.6	2026-12-07 09:52:42.201905+00
116	1	ORDER_CREATED	shipment	LCK-REG-261210-000012	\N	{"status": "BOOKED", "service": "REG", "total_cost": 11500, "tariff_snapshot": {"base_price": 9000, "total_cost": 11500, "route_scope": "INTER_CITY", "service_code": "REG", "extra_kg_cost": 0, "shipping_cost": 9000, "insurance_cost": 2500, "insurance_rate": 0.002, "distance_surcharge": 0, "volumetric_divisor": 6000, "chargeable_weight_kg": 1, "pricing_formula_note": "Tarif dasar REG", "estimated_distance_km": 44.7}, "assigned_courier_id": null}	27b6bfbacae9fbf8a99d2ed7f134ac92	172.19.0.12	2026-12-10 10:54:55.697263+00
117	\N	ONLINE_PAYMENT_SIMULATED	shipment	LCK-REG-261210-000012	\N	{"payment_ref": "PAY-QRIS-100572", "payment_method": "QRIS LacakIn", "payment_status": "PAID"}	af9e66b6d81afc62d4b4f45b245498d5	172.19.0.12	2026-12-10 10:55:00.610805+00
\.


ALTER TABLE public.audit_log ENABLE TRIGGER ALL;

--
-- Data for Name: hub_coverage; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.hub_coverage DISABLE TRIGGER ALL;

COPY public.hub_coverage (city_id, hub_id) FROM stdin;
38	1
33	1
32	1
13	1
8	1
7	1
12	3
11	3
9	3
10	6
23	13
22	13
29	17
28	17
27	17
26	17
31	19
30	19
18	19
6	19
5	19
4	19
3	19
36	25
21	25
20	25
19	25
2	25
1	25
37	32
35	32
34	32
25	32
24	32
17	32
16	32
15	32
14	32
\.


ALTER TABLE public.hub_coverage ENABLE TRIGGER ALL;

--
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.services DISABLE TRIGGER ALL;

COPY public.services (code, name, volumetric_divisor, insurance_rate, max_weight_kg) FROM stdin;
REG	Reguler	6000	0.0020	50
EXP	Express	6000	0.0020	30
KRG	Kargo	6000	0.0020	200
SDY	Same Day	5000	0.0030	10
\.


ALTER TABLE public.services ENABLE TRIGGER ALL;

--
-- Data for Name: shipments; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.shipments DISABLE TRIGGER ALL;

COPY public.shipments (code, current_status, current_location, updated_at, sender_name, sender_phone, sender_address, origin_city_id, origin_hub_id, receiver_name, receiver_phone, receiver_address, dest_city_id, dest_hub_id, service_code, weight_kg, length_cm, width_cm, height_cm, chargeable_weight_kg, declared_value, shipping_cost, insurance_cost, total_cost, payment_status, channel, created_by, created_at, version, deleted_at, deleted_by, origin_district_id, origin_village_id, origin_rt, origin_rw, origin_postal_code, dest_district_id, dest_village_id, dest_rt, dest_rw, dest_postal_code, package_type) FROM stdin;
LCK-EXP-261123-000463	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Banyuwangi	2026-11-16 02:26:28.47314+00	Toko Sinar Jatim	081244000666	Jl. Basuki Rahmat No. 34	37	31	Rina Susanti	085766001332	Jl. Diponegoro No. 56	10	6	EXP	2.00	25.00	18.00	12.00	2	500000	31500	2500	34000	COD	ONLINE	4	2026-11-23 02:24:54.485033+00	1	\N	\N	633	8318	001	002	60221	200	2343	003	004	68488	Makanan
LCK-REG-261123-000612	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-16 02:36:28.47314+00	Toko Sinar Jatim	081244002331	Jl. Basuki Rahmat No. 34	37	32	Rina Susanti	085766004662	Jl. Diponegoro No. 56	15	8	REG	4.00	25.00	18.00	12.00	4	0	18000	0	18000	COD	LOKET	4	2026-11-23 02:24:54.48505+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Dokumen
LCK-SDY-261123-000562	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-16 02:51:28.47314+00	Toko Sinar Jatim	081244001776	Jl. Basuki Rahmat No. 34	37	32	Rina Susanti	085766003552	Jl. Diponegoro No. 56	15	8	SDY	2.00	25.00	18.00	12.00	2	2500000	28500	7500	36000	PAID	ONLINE	4	2026-11-23 02:24:54.485046+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-SDY-261123-000521	DISIMPAN	DC Rungkut, Surabaya	2026-11-23 07:22:01.226177+00	UD Karya Mandiri	081244001332	Jl. Ahmad Yani No. 78	37	32	Hendra Kusuma	085766002664	Jl. Veteran No. 90	15	8	SDY	1.00	25.00	18.00	12.00	1	500000	22500	2500	25000	COD	ONLINE	4	2026-11-23 02:24:54.485038+00	1	2026-11-23 07:22:01.226177+00	2	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-SDY-261123-000489	DITERIMA	DC Rungkut, Surabaya	2026-11-16 02:56:28.47314+00	Andi Kurniawan	081244000888	Jl. Diponegoro No. 56	37	32	Sari Indah	085766001776	Jl. Pemuda No. 12	15	8	SDY	3.00	25.00	18.00	12.00	3	1500000	34500	4500	39000	PAID	ONLINE	4	2026-11-23 02:24:54.485035+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-SDY-261122-000365	SELESAI	Diterima Penerima di Sidoarjo	2026-11-22 05:00:00+00	Surya Elektronik	081255003690	Jl. Basuki Rahmat No. 45	37	32	Fajar Kurniawan	085677009630	Jl. Sudirman No. 88	15	8	SDY	1.00	25.00	20.00	12.00	2	500000	28500	2500	31000	COD	LOKET	27	2026-11-22 01:00:00+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-SDY-261123-000448	SELESAI	Diterima Penerima di Sidoarjo	2026-11-16 01:26:28.47314+00	Dewi Sartika	081244000444	Jl. Veteran No. 90	37	32	Tono Wijaya	085766000888	Jl. Basuki Rahmat No. 34	15	8	SDY	2.00	25.00	18.00	12.00	2	2500000	28500	7500	36000	PAID	ONLINE	4	2026-11-23 02:24:54.485031+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-REG-261123-000570	DISIMPAN	Hub Kurir Sidoarjo	2026-11-16 00:26:28.47314+00	UD Karya Mandiri	081244001887	Jl. Ahmad Yani No. 78	15	8	Hendra Kusuma	085766003774	Jl. Veteran No. 90	16	11	REG	6.00	25.00	18.00	12.00	6	0	24000	0	24000	PAID	LOKET	4	2026-11-23 02:24:54.485047+00	1	\N	\N	313	3610	001	002	61265	331	3956	003	004	61373	Pakaian
LCK-REG-261123-000539	DITERIMA	Hub Kurir Surabaya Selatan	2026-11-16 03:11:28.47314+00	Andi Kurniawan	081244001443	Jl. Diponegoro No. 56	37	27	Sari Indah	085766002886	Jl. Pemuda No. 12	25	14	REG	2.00	25.00	18.00	12.00	2	0	12000	0	12000	PAID	LOKET	4	2026-11-23 02:24:54.485039+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Pecah Belah
LCK-EXP-261123-000588	SELESAI	Diterima Penerima di Kediri	2026-11-23 12:17:07.405673+00	Andi Kurniawan	081244001998	Jl. Diponegoro No. 56	37	28	Sari Indah	085766003996	Jl. Pemuda No. 12	30	19	EXP	4.00	25.00	18.00	12.00	4	500000	46500	2500	49000	COD	ONLINE	4	2026-11-23 02:24:54.485047+00	1	2026-11-23 12:17:07.405674+00	2	633	8318	001	002	60221	607	8086	003	004	64114	Makanan
LCK-KRG-261123-000604	DITERIMA	Hub Regional Kediri	2026-11-16 02:46:28.47314+00	CV Maju Bersama	081244002220	Jl. Pemuda No. 12	30	19	Bambang Pamungkas	085766004440	Jl. Ahmad Yani No. 78	32	20	KRG	38.00	55.00	40.00	35.00	38	1500000	221000	3000	224000	PAID	ONLINE	4	2026-11-23 02:24:54.485049+00	1	\N	\N	607	8086	001	002	64114	613	8153	003	004	65126	Elektronik
LCK-KRG-261123-000505	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Malang Kota)	2026-11-16 03:01:28.47314+00	CV Maju Bersama	081244001110	Jl. Pemuda No. 12	30	19	Bambang Pamungkas	085766002220	Jl. Ahmad Yani No. 78	32	20	KRG	28.00	55.00	40.00	35.00	28	2500000	171000	5000	176000	PAID	ONLINE	4	2026-11-23 02:24:54.485036+00	1	\N	\N	607	8086	001	002	64114	613	8153	003	004	65126	Elektronik
LCK-EXP-261123-000620	SELESAI	Diterima Penerima di Malang	2026-11-23 10:43:34.409054+00	UD Karya Mandiri	081244002442	Jl. Ahmad Yani No. 78	37	30	Hendra Kusuma	085766004884	Jl. Veteran No. 90	32	20	EXP	3.00	25.00	18.00	12.00	3	2500000	31000	5000	36000	PAID	ONLINE	4	2026-11-23 02:24:54.485051+00	1	2026-11-23 10:43:34.409054+00	1	633	8318	001	002	60221	613	8153	003	004	65126	Elektronik
LCK-REG-261123-000596	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-16 01:26:28.47314+00	Dewi Sartika	081244002109	Jl. Veteran No. 90	9	3	Tono Wijaya	085766004218	Jl. Basuki Rahmat No. 34	37	32	REG	2.00	25.00	18.00	12.00	2	0	20000	0	20000	PAID	LOKET	4	2026-11-23 02:24:54.485048+00	1	\N	\N	169	2095	001	002	68168	633	8318	003	004	60221	Pecah Belah
LCK-REG-261123-000497	SELESAI	Diterima Penerima di Surabaya	2026-11-23 12:17:11.880387+00	Dewi Sartika	081244000999	Jl. Veteran No. 90	9	3	Tono Wijaya	085766001998	Jl. Basuki Rahmat No. 34	37	32	REG	4.00	25.00	18.00	12.00	4	0	30000	0	30000	COD	LOKET	4	2026-11-23 02:24:54.485036+00	1	2026-11-23 12:17:11.880387+00	2	169	2095	001	002	68168	633	8318	003	004	60221	Dokumen
LCK-EXP-261123-000547	SELESAI	Diterima Penerima di Surabaya	2026-11-23 12:30:10.798168+00	Dewi Sartika	081244001554	Jl. Veteran No. 90	15	9	Tono Wijaya	085766003108	Jl. Basuki Rahmat No. 34	37	32	EXP	5.00	25.00	18.00	12.00	5	1500000	32500	3000	35500	PAID	ONLINE	4	2026-11-23 02:24:54.485039+00	1	2026-11-23 12:30:10.798168+00	2	313	3610	001	002	61265	633	8318	003	004	60221	Umum
LCK-KRG-261123-000554	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-16 01:26:28.47314+00	CV Maju Bersama	081244001665	Jl. Pemuda No. 12	32	20	Bambang Pamungkas	085766003330	Jl. Ahmad Yani No. 78	37	32	KRG	33.00	55.00	40.00	35.00	33	0	176000	0	176000	COD	LOKET	4	2026-11-23 02:24:54.48504+00	1	\N	\N	613	8153	001	002	65126	633	8318	003	004	60221	Pecah Belah
LCK-KRG-261123-000455	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-16 02:41:28.47314+00	CV Maju Bersama	081244000555	Jl. Pemuda No. 12	32	20	Bambang Pamungkas	085766001110	Jl. Ahmad Yani No. 78	37	32	KRG	23.00	55.00	40.00	35.00	23	0	131000	0	131000	PAID	LOKET	4	2026-11-23 02:24:54.485032+00	1	\N	\N	613	8153	001	002	65126	633	8318	003	004	60221	Pecah Belah
DR-RESI-001	DITERIMA	DC Rungkut, Surabaya	2026-11-15 23:50:52.756416+00	Toko Sinar Jatim	081244000111	Jl. Basuki Rahmat No. 34	37	32	Rina Susanti	085766000222	Jl. Diponegoro No. 56	15	8	REG	2.00	25.00	18.00	12.00	2	0	12000	0	12000	PAID	LOKET	4	2026-11-23 02:24:54.484827+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Umum
DR-RESI-002	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-15 23:50:52.858258+00	UD Karya Mandiri	081244000222	Jl. Ahmad Yani No. 78	37	30	Hendra Kusuma	085766000444	Jl. Veteran No. 90	32	20	EXP	3.00	25.00	18.00	12.00	3	1500000	31000	3000	34000	PAID	ONLINE	4	2026-11-23 02:24:54.485026+00	1	\N	\N	633	8318	001	002	60221	613	8153	003	004	65126	Umum
LCK-SDY-261123-000687	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-16 00:26:28.47314+00	Andi Kurniawan	081244003108	Jl. Diponegoro No. 56	37	32	Sari Indah	085766006216	Jl. Pemuda No. 12	15	8	SDY	2.00	25.00	18.00	12.00	2	2500000	28500	7500	36000	PAID	ONLINE	4	2026-11-23 02:24:54.485055+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-SDY-261123-000646	DISIMPAN	DC Rungkut, Surabaya	2026-11-23 12:30:07.024276+00	Dewi Sartika	081244002664	Jl. Veteran No. 90	37	32	Tono Wijaya	085766005328	Jl. Basuki Rahmat No. 34	15	8	SDY	1.00	25.00	18.00	12.00	1	500000	22500	2500	25000	COD	ONLINE	4	2026-11-23 02:24:54.485052+00	1	2026-11-23 12:30:07.024276+00	2	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-REG-261123-000638	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-15 23:26:28.47314+00	Andi Kurniawan	081244002553	Jl. Diponegoro No. 56	37	27	Sari Indah	085766005106	Jl. Pemuda No. 12	25	14	REG	6.00	25.00	18.00	12.00	6	0	24000	0	24000	PAID	LOKET	4	2026-11-23 02:24:54.485051+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Pakaian
LCK-KRG-261123-000653	SELESAI	Diterima Penerima di Surabaya	2026-11-23 07:11:04.84432+00	CV Maju Bersama	081244002775	Jl. Pemuda No. 12	32	20	Bambang Pamungkas	085766005550	Jl. Ahmad Yani No. 78	37	32	KRG	18.00	55.00	40.00	35.00	18	0	108500	0	108500	PAID	LOKET	4	2026-11-23 02:24:54.485053+00	1	2026-11-23 07:11:04.84432+00	2	613	8153	001	002	65126	633	8318	003	004	60221	Pecah Belah
DR-RESI-003	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-15 23:50:52.874233+00	Andi Kurniawan	081244000333	Jl. Diponegoro No. 56	37	27	Sari Indah	085766000666	Jl. Pemuda No. 12	25	14	REG	4.00	25.00	18.00	12.00	4	0	18000	0	18000	COD	LOKET	4	2026-11-23 02:24:54.48503+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Umum
LCK-REG-261123-000711	DITERIMA	Hub Regional Singosari, Malang	2026-11-23 02:57:52.938333+00	Gudang Utama Surabaya	081234567890	Jl. Rungkut Industri No. 10	38	1	Cabang Malang	081298765432	Jl. Soekarno Hatta No. 5	31	19	REG	2.50	25.00	18.00	12.00	3	0	25000	0	25000	COD	LOKET	1	2026-11-23 02:57:52.938333+00	1	\N	\N	664	8471	001	002	65315	610	8132	003	004	66117	Pecah Belah
LCK-KRG-261124-000017	BATAL	Dibatalkan Otomatis (Batas Bayar 15 Menit Habis)	2026-11-24 07:22:17.366142+00	Hilwa Ainindhiska Aisyah	089272726373	jl rungkut barata uc no 7	37	32	Ammar Arifin	08522435335636	jalan nyawangan kras	6	19	KRG	5.00	23.00	15.00	10.00	5	1000000	56000	2000	58000	UNPAID	ONLINE	\N	2026-11-24 06:38:49.45701+00	2	\N	\N	657	8442	001	002	60237	91	1196	002	024	64568	Makanan
LCK-REG-261127-000014	BOOKED	Menunggu Penjemputan Kurir (Surabaya)	2026-11-26 19:22:01.636276+00	Ammar	081254036418	Jl. Tambak Sari	37	32	Hilwa	081237474847	Jl. Satu Dua Tiga	15	32	REG	1.00	20.00	15.00	10.00	1	10000000	9000	20000	29000	PAID	ONLINE	1	2026-11-26 19:21:46.815266+00	2	\N	\N	651	8418	001	002	60191	325	3850	001	002	61257	Elektronik
LCK-REG-261117-000016	SELESAI	Diterima Penerima di Surabaya	2026-11-17 06:22:00+00	Boutique Melati	081255000861	Jl. Gajah Mada No. 73	15	9	Nia Ramadhani	085677002247	Jl. Ahmad Yani No. 112	37	27	REG	8.00	28.00	20.00	14.00	8	0	30000	0	30000	COD	ONLINE	28	2026-11-17 02:22:00+00	1	\N	\N	313	3611	001	002	61265	633	8319	003	004	60222	Dokumen
LCK-REG-261117-000024	SELESAI	Diterima Penerima di Surabaya	2026-11-17 07:44:00+00	UD Berkah Sentosa	081255001722	Jl. Sudirman No. 88	14	7	Putri Maharani	085677004494	Jl. Veteran No. 15	37	32	REG	3.00	28.00	20.00	14.00	3	2500000	15000	5000	20000	UNPAID	LOKET	4	2026-11-17 03:44:00+00	1	\N	\N	289	3247	001	002	67163	633	8320	003	004	60223	Elektronik
LCK-EXP-261117-000032	SELESAI	Diterima Penerima di Banyuwangi	2026-11-17 08:11:00+00	Apotek Sehat Sentosa	081255002583	Jl. Ahmad Yani No. 112	37	31	Budi Santoso	085677006741	Jl. Pemuda No. 64	10	6	EXP	6.00	30.00	22.00	15.00	6	0	61500	0	61500	PAID	ONLINE	30	2026-11-17 04:11:00+00	1	\N	\N	633	8318	001	002	60221	200	2343	003	004	68488	Pakaian
LCK-REG-261117-000040	SELESAI	Diterima Penerima di Bojonegoro	2026-11-17 09:33:00+00	Andi Wijaya	081255003444	Jl. Veteran No. 15	37	32	Yuniarti	085677008988	Jl. Diponegoro No. 28	22	13	REG	5.00	28.00	20.00	14.00	5	4500000	35000	9000	44000	COD	LOKET	25	2026-11-17 05:33:00+00	1	\N	\N	633	8319	001	002	60222	442	5509	003	004	62165	Makanan
LCK-KRG-261117-000057	SELESAI	Diterima Penerima di Jember	2026-11-17 10:00:00+00	Dapur Ibu Sari	081255004305	Jl. Pemuda No. 64	37	32	Ahmad Fauzi	085677011235	Jl. Majapahit No. 52	9	3	KRG	65.00	60.00	45.00	40.00	65	0	392000	0	392000	UNPAID	ONLINE	32	2026-11-17 06:00:00+00	1	\N	\N	633	8320	001	002	60223	169	2097	003	004	68168	Pecah Belah
LCK-SDY-261117-000065	SELESAI	Diterima Penerima di Sidoarjo	2026-11-17 11:22:00+00	Surya Elektronik	081255005166	Jl. Diponegoro No. 28	37	32	Fajar Kurniawan	085677013482	Jl. Soekarno Hatta No. 31	15	8	SDY	3.00	25.00	20.00	12.00	3	1500000	34500	4500	39000	PAID	LOKET	27	2026-11-17 07:22:00+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-REG-261117-000073	SELESAI	Diterima Penerima di Kediri	2026-11-17 12:44:00+00	CV Sumber Makmur	081255006027	Jl. Majapahit No. 52	37	32	Hendra Gunawan	085677015729	Jl. Pahlawan No. 19	30	19	REG	2.00	28.00	20.00	14.00	2	0	20000	0	20000	COD	ONLINE	3	2026-11-17 08:44:00+00	1	\N	\N	633	8319	001	002	60222	607	8087	003	004	64118	Dokumen
LCK-KRG-261118-000080	SELESAI	Diterima Penerima di Jember	2026-11-18 05:00:00+00	Kopi Nusantara	081255002460	Jl. Basuki Rahmat No. 45	37	32	Bagus Setiawan	085677006420	Jl. Sudirman No. 88	9	3	KRG	25.00	60.00	45.00	40.00	25	500000	172000	2500	174500	UNPAID	LOKET	29	2026-11-18 01:00:00+00	1	\N	\N	633	8320	001	002	60223	169	2097	003	004	68168	Elektronik
LCK-EXP-261118-000098	GAGAL_KIRIM	Penerima Tidak di Tempat (Hub Regional Madura, Pamekasan)	2026-11-18 06:22:00+00	PT Nusantara Jaya	081255003321	Jl. Gajah Mada No. 73	37	29	Rizky Pratama	085677008667	Jl. Ahmad Yani No. 112	28	17	EXP	4.00	30.00	22.00	15.00	4	0	46500	0	46500	PAID	ONLINE	24	2026-11-18 02:22:00+00	1	\N	\N	633	8318	001	002	60221	567	7563	003	004	69371	Pakaian
LCK-REG-261118-000106	SELESAI	Diterima Penerima di Kediri	2026-11-18 07:44:00+00	Bintang Teknik	081255004182	Jl. Sudirman No. 88	37	32	Siti Rahmawati	085677010914	Jl. Veteran No. 15	30	19	REG	11.00	28.00	20.00	14.00	11	2500000	65000	5000	70000	COD	LOKET	31	2026-11-18 03:44:00+00	1	\N	\N	633	8319	001	002	60222	607	8087	003	004	64118	Makanan
LCK-REG-261118-000114	SELESAI	Diterima Penerima di Madiun	2026-11-18 08:11:00+00	Rina Hartono	081255005043	Jl. Ahmad Yani No. 112	37	28	Dian Permata	085677013161	Jl. Pemuda No. 64	36	25	REG	6.00	28.00	20.00	14.00	6	0	40000	0	40000	UNPAID	ONLINE	26	2026-11-18 04:11:00+00	1	\N	\N	633	8320	001	002	60223	630	8293	003	004	63117	Pecah Belah
LCK-SDY-261118-000122	SELESAI	Diterima Penerima di Gresik	2026-11-18 09:33:00+00	Toko Jaya Abadi	081255005904	Jl. Veteran No. 15	37	32	Dewi Anggraini	085677015408	Jl. Diponegoro No. 28	25	14	SDY	4.00	25.00	20.00	12.00	4	4500000	40500	13500	54000	PAID	LOKET	2	2026-11-18 05:33:00+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Makanan
LCK-SDY-261118-000130	SELESAI	Diterima Penerima di Sidoarjo	2026-11-18 13:11:00+00	Surya Elektronik	081255000738	Jl. Soekarno Hatta No. 31	37	32	Fajar Kurniawan	085677001926	Jl. Basuki Rahmat No. 45	15	8	SDY	2.00	25.00	20.00	12.00	2	3500000	28500	10500	39000	PAID	LOKET	27	2026-11-18 09:11:00+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Dokumen
LCK-REG-261118-000148	SELESAI	Diterima Penerima di Bojonegoro	2026-11-18 14:33:00+00	CV Sumber Makmur	081255001599	Jl. Pahlawan No. 19	37	32	Hendra Gunawan	085677004173	Jl. Gajah Mada No. 73	22	13	REG	2.00	28.00	20.00	14.00	2	0	20000	0	20000	COD	ONLINE	3	2026-11-18 10:33:00+00	1	\N	\N	633	8319	001	002	60222	442	5509	003	004	62165	Elektronik
LCK-KRG-261119-000154	SELESAI	Diterima Penerima di Mojokerto	2026-11-19 05:00:00+00	Andi Wijaya	081255004920	Jl. Basuki Rahmat No. 45	15	8	Yuniarti	085677012840	Jl. Sudirman No. 88	16	11	KRG	35.00	60.00	45.00	40.00	35	500000	164000	2500	166500	COD	LOKET	25	2026-11-19 01:00:00+00	1	\N	\N	313	3611	001	002	61265	331	3957	003	004	61373	Pecah Belah
LCK-REG-261119-000162	SELESAI	Diterima Penerima di Malang	2026-11-19 06:22:00+00	Dapur Ibu Sari	081255005781	Jl. Gajah Mada No. 73	37	30	Ahmad Fauzi	085677015087	Jl. Ahmad Yani No. 112	32	20	REG	12.00	28.00	20.00	14.00	12	0	56000	0	56000	UNPAID	ONLINE	32	2026-11-19 02:22:00+00	1	\N	\N	633	8320	001	002	60223	613	8155	003	004	65126	Makanan
LCK-KRG-261119-000170	SELESAI	Diterima Penerima di Jember	2026-11-19 10:00:00+00	Rina Hartono	081255000615	Jl. Pemuda No. 64	37	32	Dian Permata	085677001605	Jl. Majapahit No. 52	9	3	KRG	50.00	60.00	45.00	40.00	50	0	309500	0	309500	UNPAID	ONLINE	26	2026-11-19 06:00:00+00	1	\N	\N	633	8320	001	002	60223	169	2097	003	004	68168	Pecah Belah
LCK-SDY-261119-000188	SELESAI	Diterima Penerima di Gresik	2026-11-19 11:22:00+00	Toko Jaya Abadi	081255001476	Jl. Diponegoro No. 28	37	32	Dewi Anggraini	085677003852	Jl. Soekarno Hatta No. 31	25	14	SDY	3.00	25.00	20.00	12.00	3	1500000	34500	4500	39000	PAID	LOKET	2	2026-11-19 07:22:00+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Makanan
LCK-EXP-261127-000022	DITERIMA	DC Rungkut, Surabaya	2026-11-26 19:38:25.144758+00	Ammar	081254036418	Jl Saja	37	32	Hilwa	081273747884	Jl Aja	15	32	EXP	1.00	20.00	15.00	10.00	1	1000000	14500	2500	17000	PAID	LOKET	1	2026-11-26 19:38:23.311246+00	2	\N	\N	651	8418	\N	\N	60191	330	3948	\N	\N	61256	Umum
LCK-EXP-261207-000017	DITERIMA	DC Rungkut, Surabaya	2026-12-07 09:52:42.105374+00	Uji Failover Laptop 1	081234567890	Jl. Ahmad Yani No. 117 Surabaya	38	32	Penerima PC 2 Standby	081298765432	Jl. Soekarno Hatta No. 10 Malang	31	19	EXP	2.50	0.00	0.00	0.00	3	0	39000	0	39000	PAID	LOKET	1	2026-12-07 09:52:42.105374+00	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	Elektronik
LCK-REG-261119-000196	SELESAI	Diterima Penerima di Kediri	2026-11-19 12:44:00+00	Boutique Melati	081255002337	Jl. Majapahit No. 52	37	32	Nia Ramadhani	085677006099	Jl. Pahlawan No. 19	30	19	REG	8.00	28.00	20.00	14.00	8	0	50000	0	50000	COD	ONLINE	28	2026-11-19 08:44:00+00	1	\N	\N	633	8319	001	002	60222	607	8087	003	004	64118	Dokumen
LCK-REG-261119-000204	SELESAI	Diterima Penerima di Madiun	2026-11-19 13:11:00+00	UD Berkah Sentosa	081255003198	Jl. Soekarno Hatta No. 31	37	28	Putri Maharani	085677008346	Jl. Basuki Rahmat No. 45	36	25	REG	3.00	28.00	20.00	14.00	3	3500000	25000	7000	32000	UNPAID	LOKET	4	2026-11-19 09:11:00+00	1	\N	\N	633	8320	001	002	60223	630	8293	003	004	63117	Elektronik
LCK-EXP-261119-000212	SELESAI	Diterima Penerima di Gresik	2026-11-19 14:33:00+00	Apotek Sehat Sentosa	081255004059	Jl. Pahlawan No. 19	37	27	Budi Santoso	085677010593	Jl. Gajah Mada No. 73	25	14	EXP	2.00	30.00	22.00	15.00	2	0	19000	0	19000	PAID	ONLINE	30	2026-11-19 10:33:00+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Pakaian
LCK-REG-261120-000227	SELESAI	Diterima Penerima di Kediri	2026-11-20 07:44:00+00	Andi Wijaya	081255000492	Jl. Sudirman No. 88	37	32	Yuniarti	085677001284	Jl. Veteran No. 15	30	19	REG	5.00	28.00	20.00	14.00	5	2500000	35000	5000	40000	COD	LOKET	25	2026-11-20 03:44:00+00	1	\N	\N	633	8319	001	002	60222	607	8087	003	004	64118	Makanan
LCK-REG-261120-000235	SELESAI	Diterima Penerima di Madiun	2026-11-20 08:11:00+00	Dapur Ibu Sari	081255001353	Jl. Ahmad Yani No. 112	37	28	Ahmad Fauzi	085677003531	Jl. Pemuda No. 64	36	25	REG	12.00	28.00	20.00	14.00	12	0	70000	0	70000	UNPAID	ONLINE	32	2026-11-20 04:11:00+00	1	\N	\N	633	8320	001	002	60223	630	8293	003	004	63117	Pecah Belah
LCK-SDY-261120-000243	GAGAL_KIRIM	Penerima Tidak di Tempat (Hub Kurir Sidoarjo)	2026-11-20 09:33:00+00	Surya Elektronik	081255002214	Jl. Veteran No. 15	37	32	Fajar Kurniawan	085677005778	Jl. Diponegoro No. 28	15	8	SDY	4.00	25.00	20.00	12.00	4	4500000	40500	13500	54000	PAID	LOKET	27	2026-11-20 05:33:00+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Makanan
LCK-KRG-261120-000250	SELESAI	Diterima Penerima di Mojokerto	2026-11-20 10:00:00+00	CV Sumber Makmur	081255003075	Jl. Pemuda No. 64	15	8	Hendra Gunawan	085677008025	Jl. Majapahit No. 52	16	11	KRG	60.00	60.00	45.00	40.00	60	0	264000	0	264000	COD	ONLINE	3	2026-11-20 06:00:00+00	1	\N	\N	313	3611	001	002	61265	331	3957	003	004	61373	Pecah Belah
LCK-REG-261120-000268	SELESAI	Diterima Penerima di Malang	2026-11-20 11:22:00+00	Kopi Nusantara	081255003936	Jl. Diponegoro No. 28	37	30	Bagus Setiawan	085677010272	Jl. Soekarno Hatta No. 31	32	20	REG	9.00	28.00	20.00	14.00	9	1500000	44000	3000	47000	UNPAID	LOKET	29	2026-11-20 07:22:00+00	1	\N	\N	633	8320	001	002	60223	613	8155	003	004	65126	Elektronik
LCK-EXP-261120-000276	SELESAI	Diterima Penerima di Kediri	2026-11-20 12:44:00+00	PT Nusantara Jaya	081255004797	Jl. Majapahit No. 52	7	1	Rizky Pratama	085677012519	Jl. Pahlawan No. 19	30	19	EXP	8.00	30.00	22.00	15.00	8	0	76500	0	76500	PAID	ONLINE	24	2026-11-20 08:44:00+00	1	\N	\N	115	1500	001	002	65167	607	8086	003	004	64114	Pakaian
LCK-REG-261120-000284	SELESAI	Diterima Penerima di Sidoarjo	2026-11-20 13:11:00+00	Bintang Teknik	081255005658	Jl. Soekarno Hatta No. 31	37	32	Siti Rahmawati	085677014766	Jl. Basuki Rahmat No. 45	15	8	REG	11.00	28.00	20.00	14.00	11	3500000	39000	7000	46000	COD	LOKET	31	2026-11-20 09:11:00+00	1	\N	\N	633	8319	001	002	60222	313	3611	003	004	61265	Makanan
LCK-KRG-261121-000291	DISIMPAN	Hub Kurir Sidoarjo	2026-11-21 05:00:00+00	Bintang Teknik	081255001230	Jl. Basuki Rahmat No. 45	15	8	Siti Rahmawati	085677003210	Jl. Sudirman No. 88	16	11	KRG	20.00	60.00	45.00	40.00	20	500000	104000	2500	106500	COD	LOKET	31	2026-11-21 01:00:00+00	1	\N	\N	313	3611	001	002	61265	331	3957	003	004	61373	Pecah Belah
LCK-REG-261121-000309	DITERIMA	Loket Gubeng, Surabaya	2026-11-21 06:22:00+00	Rina Hartono	081255002091	Jl. Gajah Mada No. 73	37	30	Dian Permata	085677005457	Jl. Ahmad Yani No. 112	32	20	REG	6.00	28.00	20.00	14.00	6	0	32000	0	32000	UNPAID	ONLINE	26	2026-11-21 02:22:00+00	1	\N	\N	633	8320	001	002	60223	613	8155	003	004	65126	Umum
LCK-SDY-261121-000317	SELESAI	Diterima Penerima di Gresik	2026-11-21 07:44:00+00	Toko Jaya Abadi	081255002952	Jl. Sudirman No. 88	37	32	Dewi Anggraini	085677007704	Jl. Veteran No. 15	25	14	SDY	5.00	25.00	20.00	12.00	5	2500000	46500	7500	54000	PAID	LOKET	2	2026-11-21 03:44:00+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Dokumen
LCK-REG-261121-000325	SELESAI	Diterima Penerima di Sidoarjo	2026-11-21 08:11:00+00	Boutique Melati	081255003813	Jl. Ahmad Yani No. 112	37	32	Nia Ramadhani	085677009951	Jl. Pemuda No. 64	15	8	REG	8.00	28.00	20.00	14.00	8	0	30000	0	30000	COD	ONLINE	28	2026-11-21 04:11:00+00	1	\N	\N	633	8319	001	002	60222	313	3611	003	004	61265	Elektronik
LCK-REG-261121-000333	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-21 09:33:00+00	UD Berkah Sentosa	081255004674	Jl. Veteran No. 15	32	21	Putri Maharani	085677012198	Jl. Diponegoro No. 28	37	32	REG	3.00	28.00	20.00	14.00	3	4500000	20000	9000	29000	UNPAID	LOKET	4	2026-11-21 05:33:00+00	1	\N	\N	613	8155	001	002	65126	633	8320	003	004	60223	Pakaian
LCK-KRG-261121-000341	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-21 10:00:00+00	Apotek Sehat Sentosa	081255005535	Jl. Pemuda No. 64	33	22	Budi Santoso	085677014445	Jl. Majapahit No. 52	9	3	KRG	70.00	60.00	45.00	40.00	70	0	396800	0	396800	PAID	ONLINE	30	2026-11-21 06:00:00+00	1	\N	\N	618	8210	001	002	67222	169	2095	003	004	68168	Elektronik
LCK-EXP-261121-000358	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-21 14:33:00+00	PT Nusantara Jaya	081255000369	Jl. Pahlawan No. 19	37	27	Rizky Pratama	085677000963	Jl. Gajah Mada No. 73	25	14	EXP	4.00	30.00	22.00	15.00	4	0	28000	0	28000	PAID	ONLINE	24	2026-11-21 10:33:00+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Pecah Belah
LCK-REG-261122-000373	SELESAI	Diterima Penerima di Surabaya	2026-11-22 06:22:00+00	CV Sumber Makmur	081255004551	Jl. Gajah Mada No. 73	15	9	Hendra Gunawan	085677011877	Jl. Ahmad Yani No. 112	37	27	REG	2.00	28.00	20.00	14.00	2	0	12000	0	12000	COD	ONLINE	3	2026-11-22 02:22:00+00	1	\N	\N	313	3611	001	002	61265	633	8319	003	004	60222	Dokumen
LCK-REG-261122-000381	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-22 07:44:00+00	Kopi Nusantara	081255005412	Jl. Sudirman No. 88	14	7	Bagus Setiawan	085677014124	Jl. Veteran No. 15	37	32	REG	9.00	28.00	20.00	14.00	9	2500000	33000	5000	38000	UNPAID	LOKET	29	2026-11-22 03:44:00+00	1	\N	\N	289	3247	001	002	67163	633	8320	003	004	60223	Elektronik
LCK-REG-261122-000399	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Malang Kota)	2026-11-22 11:22:00+00	UD Berkah Sentosa	081255000246	Jl. Diponegoro No. 28	37	30	Putri Maharani	085677000642	Jl. Soekarno Hatta No. 31	32	20	REG	3.00	28.00	20.00	14.00	3	1500000	20000	3000	23000	UNPAID	LOKET	4	2026-11-22 07:22:00+00	1	\N	\N	633	8320	001	002	60223	613	8155	003	004	65126	Pakaian
LCK-EXP-261122-000407	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-22 12:44:00+00	Apotek Sehat Sentosa	081255001107	Jl. Majapahit No. 52	7	1	Budi Santoso	085677002889	Jl. Pahlawan No. 19	30	19	EXP	2.00	30.00	22.00	15.00	2	0	31500	0	31500	PAID	ONLINE	30	2026-11-22 08:44:00+00	1	\N	\N	115	1500	001	002	65167	607	8086	003	004	64114	Makanan
LCK-REG-261122-000415	DISIMPAN	DC Rungkut, Surabaya	2026-11-22 13:11:00+00	Andi Wijaya	081255001968	Jl. Soekarno Hatta No. 31	37	32	Yuniarti	085677005136	Jl. Basuki Rahmat No. 45	15	8	REG	5.00	28.00	20.00	14.00	5	3500000	21000	7000	28000	COD	LOKET	25	2026-11-22 09:11:00+00	1	\N	\N	633	8319	001	002	60222	313	3611	003	004	61265	Pecah Belah
LCK-REG-261122-000423	DITERIMA	Loket Lowokwaru, Malang	2026-11-22 14:33:00+00	Dapur Ibu Sari	081255002829	Jl. Pahlawan No. 19	32	21	Ahmad Fauzi	085677007383	Jl. Gajah Mada No. 73	37	32	REG	12.00	28.00	20.00	14.00	12	0	56000	0	56000	UNPAID	ONLINE	32	2026-11-22 10:33:00+00	1	\N	\N	613	8155	001	002	65126	633	8320	003	004	60223	Umum
LCK-KRG-261123-000430	SELESAI	Diterima Penerima di Jember	2026-11-23 05:00:00+00	UD Berkah Sentosa	081255006150	Jl. Basuki Rahmat No. 45	37	32	Putri Maharani	085677016050	Jl. Sudirman No. 88	9	3	KRG	40.00	60.00	45.00	40.00	40	500000	254500	2500	257000	UNPAID	LOKET	4	2026-11-23 01:00:00+00	1	\N	\N	633	8320	001	002	60223	169	2097	003	004	68168	Pecah Belah
LCK-REG-261123-000471	DISIMPAN	DC Rungkut, Surabaya	2026-11-16 00:26:28.47314+00	UD Karya Mandiri	081244000777	Jl. Ahmad Yani No. 78	15	8	Hendra Kusuma	085766001554	Jl. Veteran No. 90	16	11	REG	2.00	25.00	18.00	12.00	2	0	12000	0	12000	PAID	LOKET	4	2026-11-23 02:24:54.485034+00	1	\N	\N	313	3610	001	002	61265	331	3956	003	004	61373	Pecah Belah
LCK-REG-261123-000513	DALAM_PERJALANAN	Terminal Kargo Juanda (SUB)	2026-11-16 01:56:28.47314+00	Toko Sinar Jatim	081244001221	Jl. Basuki Rahmat No. 34	37	32	Rina Susanti	085766002442	Jl. Diponegoro No. 56	15	8	REG	6.00	25.00	18.00	12.00	6	0	24000	0	24000	PAID	LOKET	4	2026-11-23 02:24:54.485037+00	1	\N	\N	633	8318	001	002	60221	313	3610	003	004	61265	Pakaian
LCK-REG-261123-000729	SELESAI	Diterima Penerima di Sidoarjo	2026-11-23 08:11:00+00	CV Sumber Makmur	081255000123	Jl. Ahmad Yani No. 112	37	32	Hendra Gunawan	085677000321	Jl. Pemuda No. 64	15	8	REG	2.00	28.00	20.00	14.00	2	0	12000	0	12000	COD	ONLINE	3	2026-11-23 04:11:00+00	1	\N	\N	633	8319	001	002	60222	313	3611	003	004	61265	Umum
LCK-REG-261123-000737	SELESAI	Diterima Penerima di Surabaya	2026-11-23 09:33:00+00	Kopi Nusantara	081255000984	Jl. Veteran No. 15	32	21	Bagus Setiawan	085677002568	Jl. Diponegoro No. 28	37	32	REG	9.00	28.00	20.00	14.00	9	4500000	44000	9000	53000	UNPAID	LOKET	29	2026-11-23 05:33:00+00	1	\N	\N	613	8155	001	002	65126	633	8320	003	004	60223	Dokumen
LCK-KRG-261123-000745	SELESAI	Diterima Penerima di Jember	2026-11-23 10:00:00+00	PT Nusantara Jaya	081255001845	Jl. Pemuda No. 64	33	22	Rizky Pratama	085677004815	Jl. Majapahit No. 52	9	3	KRG	55.00	60.00	45.00	40.00	55	0	318800	0	318800	PAID	ONLINE	24	2026-11-23 06:00:00+00	1	\N	\N	618	8210	001	002	67222	169	2095	003	004	68168	Elektronik
LCK-REG-261123-000752	SELESAI	Diterima Penerima di Surabaya	2026-11-23 11:22:00+00	Bintang Teknik	081255002706	Jl. Diponegoro No. 28	15	9	Siti Rahmawati	085677007062	Jl. Soekarno Hatta No. 31	37	27	REG	11.00	28.00	20.00	14.00	11	1500000	39000	3000	42000	COD	LOKET	31	2026-11-23 07:22:00+00	1	\N	\N	313	3611	001	002	61265	633	8319	003	004	60222	Pakaian
LCK-REG-261123-000760	SELESAI	Diterima Penerima di Surabaya	2026-11-23 12:44:00+00	Rina Hartono	081255003567	Jl. Majapahit No. 52	14	7	Dian Permata	085677009309	Jl. Pahlawan No. 19	37	32	REG	6.00	28.00	20.00	14.00	6	0	24000	0	24000	UNPAID	ONLINE	26	2026-11-23 08:44:00+00	1	\N	\N	289	3247	001	002	67163	633	8320	003	004	60223	Makanan
LCK-REG-261123-000786	SELESAI	Diterima Penerima di Bojonegoro	2026-11-23 14:33:00+00	Boutique Melati	081255005289	Jl. Pahlawan No. 19	37	32	Nia Ramadhani	085677013803	Jl. Gajah Mada No. 73	22	13	REG	8.00	28.00	20.00	14.00	8	0	50000	0	50000	COD	ONLINE	28	2026-11-23 10:33:00+00	1	\N	\N	633	8319	001	002	60222	442	5509	003	004	62165	Umum
LCK-SDY-261124-000025	BOOKED	Menunggu Pickup Kurir (Surabaya)	2026-11-24 07:04:56.259091+00	Ammar Arifin	0812345678911	Jl Tambak Lama	37	32	Hilwa	08125337477	Jl Pucang Anom	15	32	SDY	1.00	20.00	15.00	10.00	1	0	22500	0	22500	PAID	ONLINE	2	2026-11-24 07:04:06.047055+00	2	\N	\N	649	8408	\N	\N	60127	325	3860	\N	\N	61257	Umum
LCK-REG-261124-000033	BOOKED	Menunggu Penjemputan Kurir (Surabaya)	2026-11-24 07:46:14.636416+00	Ammar Arifin	08998229833	jl rungkut medokan	37	32	Andi	089928292029	jl wonoayu simoketawang	15	32	REG	4.00	20.00	15.00	10.00	4	2000000	18000	4000	22000	PAID	ONLINE	1	2026-11-24 07:46:02.253342+00	2	\N	\N	635	8332	001	004	60295	322	3786	009	004	61261	Makanan
LCK-REG-261210-000012	BOOKED	Menunggu Penjemputan Kurir (Surabaya)	2026-12-10 10:55:00.576167+00	Ammar Arifin	0812345678	Jl. Tambak Sari	37	32	Arifin	0812345687909	Jl. Krian	15	32	REG	1.00	20.00	15.00	10.00	1	100000	9000	2500	11500	PAID	ONLINE	1	2026-12-10 10:54:55.636819+00	2	\N	\N	640	8359	001	002	60284	323	3810	001	002	61262	Pakaian
LCK-SDY-261123-000778	SELESAI	Diterima Penerima di Gresik	2026-11-23 13:11:00+00	Toko Jaya Abadi	081255004428	Jl. Soekarno Hatta No. 31	37	32	Dewi Anggraini	085677011556	Jl. Basuki Rahmat No. 45	25	14	SDY	2.00	25.00	20.00	12.00	2	3500000	28500	10500	39000	COD	LOKET	2	2026-11-23 09:11:00+00	1	\N	\N	633	8318	001	002	60221	517	6740	003	004	61155	Dokumen
LCK-REG-261123-000679	DITERIMA	DC Rungkut, Surabaya	2026-11-16 03:16:28.47314+00	UD Karya Mandiri	081244002997	Jl. Ahmad Yani No. 78	15	8	Hendra Kusuma	085766005994	Jl. Veteran No. 90	16	11	REG	4.00	25.00	18.00	12.00	4	0	18000	0	18000	COD	LOKET	4	2026-11-23 02:24:54.485055+00	1	\N	\N	313	3610	001	002	61265	331	3956	003	004	61373	Dokumen
LCK-REG-261123-000695	DITERIMA	DC Rungkut, Surabaya	2026-11-16 04:11:09.748005+00	Dewi Sartika	081244003219	Jl. Veteran No. 90	9	3	Tono Wijaya	085766006438	Jl. Basuki Rahmat No. 34	37	32	REG	6.00	25.00	18.00	12.00	6	0	40000	0	40000	PAID	LOKET	4	2026-11-23 02:24:54.485056+00	1	\N	\N	169	2095	001	002	68168	633	8318	003	004	60221	Pakaian
LCK-REG-261123-000703	DITERIMA	Hub Regional Singosari, Malang	2026-11-23 02:40:53.01831+00	Gudang Utama Surabaya	081234567890	Jl. Rungkut Industri No. 10	38	1	Cabang Malang	081298765432	Jl. Soekarno Hatta No. 5	31	19	REG	2.50	25.00	18.00	12.00	3	0	25000	0	25000	PAID	LOKET	1	2026-11-23 02:40:53.01831+00	1	\N	\N	664	8471	001	002	65315	610	8132	003	004	66117	Makanan
LCK-EXP-261123-000661	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Banyuwangi)	2026-11-16 03:06:28.47314+00	Toko Sinar Jatim	081244002886	Jl. Basuki Rahmat No. 34	37	31	Rina Susanti	085766005772	Jl. Diponegoro No. 56	10	6	EXP	2.00	25.00	18.00	12.00	2	1500000	31500	3000	34500	PAID	ONLINE	4	2026-11-23 02:24:54.485054+00	1	\N	\N	633	8318	001	002	60221	200	2343	003	004	68488	Umum
\.


ALTER TABLE public.shipments ENABLE TRIGGER ALL;

--
-- Data for Name: tracking_events; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.tracking_events DISABLE TRIGGER ALL;

COPY public.tracking_events (id, shipment_code, status, location, recorded_at, actor_id, hub_id, occurred_at, proof_status, notes) FROM stdin;
36345	LCK-KRG-261124-000017	BOOKED	DC Rungkut, Surabaya	2026-11-24 06:38:49.47891+00	\N	32	2026-11-24 06:38:49.47891+00	VERIFIED	Order dibuat (ONLINE) - Kargo 5 kg
36312	LCK-REG-261123-000786	SELESAI	Diterima Penerima di Bojonegoro	2026-11-23 14:33:00+00	33	13	2026-11-23 14:33:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36278	LCK-SDY-261123-000778	SELESAI	Diterima Penerima di Gresik	2026-11-23 13:11:00+00	5	14	2026-11-23 13:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36243	LCK-REG-261123-000760	SELESAI	Diterima Penerima di Surabaya	2026-11-23 12:44:00+00	37	32	2026-11-23 12:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36184	LCK-KRG-261123-000745	SELESAI	Diterima Penerima di Jember	2026-11-23 10:00:00+00	41	3	2026-11-23 10:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36154	LCK-REG-261123-000737	SELESAI	Diterima Penerima di Surabaya	2026-11-23 09:33:00+00	34	32	2026-11-23 09:33:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36248	LCK-SDY-261122-000365	SELESAI	Diterima Penerima di Sidoarjo	2026-11-22 05:00:00+00	5	8	2026-11-22 05:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36258	LCK-REG-261120-000268	SELESAI	Diterima Penerima di Malang	2026-11-20 11:22:00+00	34	20	2026-11-20 11:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
35997	LCK-KRG-261123-000455	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-16 02:41:28.481667+00	4	32	2026-11-23 02:24:54.570827+00	VERIFIED	\N
32990	DR-RESI-003	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-15 23:50:52.874233+00	4	14	2026-11-23 02:24:54.570822+00	VERIFIED	\N
32989	DR-RESI-002	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-15 23:50:52.858258+00	4	20	2026-11-23 02:24:54.57082+00	VERIFIED	\N
32988	DR-RESI-001	DITERIMA	DC Rungkut, Surabaya	2026-11-15 23:50:52.756416+00	4	32	2026-11-23 02:24:54.57076+00	VERIFIED	\N
35995	LCK-KRG-261123-000455	DISIMPAN	Hub Kurir Malang Kota	2026-11-15 12:26:28.481667+00	4	20	2026-11-23 02:24:54.570826+00	VERIFIED	\N
35998	LCK-EXP-261123-000463	DITERIMA	Terminal Kargo Tanjung Perak	2026-11-15 11:26:28.481667+00	4	31	2026-11-23 02:24:54.570828+00	VERIFIED	\N
36005	LCK-REG-261123-000497	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-15 09:26:28.481667+00	4	32	2026-11-23 02:24:54.570832+00	NONE	\N
36006	LCK-REG-261123-000497	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-15 19:26:28.481667+00	4	32	2026-11-23 02:24:54.570833+00	NONE	\N
36007	LCK-REG-261123-000497	SELESAI	Diterima Penerima di Surabaya	2026-11-15 22:26:28.481667+00	4	32	2026-11-23 02:24:54.570833+00	NONE	\N
36013	LCK-SDY-261123-000521	DITERIMA	DC Rungkut, Surabaya	2026-11-15 16:26:28.481667+00	4	32	2026-11-23 02:24:54.570837+00	NONE	\N
36014	LCK-SDY-261123-000521	DISIMPAN	DC Rungkut, Surabaya	2026-11-15 23:26:28.481667+00	4	32	2026-11-23 02:24:54.570838+00	NONE	\N
36016	LCK-EXP-261123-000547	DITERIMA	Loket Sidoarjo Kota	2026-11-15 03:26:28.481667+00	4	9	2026-11-23 02:24:54.570839+00	NONE	\N
36017	LCK-EXP-261123-000547	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-15 15:26:28.481667+00	4	32	2026-11-23 02:24:54.570841+00	NONE	\N
36018	LCK-EXP-261123-000547	SELESAI	Diterima Penerima di Surabaya	2026-11-15 21:26:28.481667+00	4	32	2026-11-23 02:24:54.570842+00	NONE	\N
36027	LCK-EXP-261123-000588	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-15 15:26:28.481667+00	4	19	2026-11-23 02:24:54.570847+00	NONE	\N
36028	LCK-EXP-261123-000588	SELESAI	Diterima Penerima di Kediri	2026-11-15 19:26:28.481667+00	4	19	2026-11-23 02:24:54.570848+00	NONE	\N
36035	LCK-EXP-261123-000620	DITERIMA	Loket Gubeng, Surabaya	2026-11-14 23:26:28.481667+00	4	30	2026-11-23 02:24:54.570852+00	NONE	\N
36036	LCK-EXP-261123-000620	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-15 12:26:28.481667+00	4	20	2026-11-23 02:24:54.570852+00	NONE	\N
36037	LCK-EXP-261123-000620	SELESAI	Diterima Penerima di Malang	2026-11-15 17:26:28.481667+00	4	20	2026-11-23 02:24:54.570853+00	NONE	\N
36040	LCK-SDY-261123-000646	DITERIMA	DC Rungkut, Surabaya	2026-11-15 18:26:28.481667+00	4	32	2026-11-23 02:24:54.570855+00	NONE	\N
36041	LCK-SDY-261123-000646	DISIMPAN	DC Rungkut, Surabaya	2026-11-15 22:26:28.481667+00	4	32	2026-11-23 02:24:54.570855+00	NONE	\N
36042	LCK-KRG-261123-000653	DITERIMA	Hub Kurir Malang Kota	2026-11-14 19:26:28.481667+00	4	20	2026-11-23 02:24:54.570856+00	NONE	\N
36044	LCK-KRG-261123-000653	SELESAI	Diterima Penerima di Surabaya	2026-11-15 15:26:28.481667+00	4	32	2026-11-23 02:24:54.570857+00	NONE	\N
36348	LCK-KRG-261124-000017	BATAL	Sistem Pembayaran Otomatis	2026-11-24 07:22:17.369401+00	\N	32	2026-11-24 07:22:17.369401+00	NONE	Pesanan dibatalkan otomatis karena pembayaran online tidak diselesaikan dalam batas waktu 15 menit. Paket tidak dijadwalkan untuk penjemputan kurir.
36350	LCK-REG-261124-000033	BOOKED	Menunggu Penjemputan Kurir (Surabaya)	2026-11-24 07:46:14.724514+00	\N	32	2026-11-24 07:46:14.724514+00	VERIFIED	Pembayaran Online Lunas via QRIS LacakIn (Ref: PAY-QRIS-374633) - Kurir wilayah Surabaya ditugaskan menjemput paket menuju gerai asal: Slamet Riyadi (KUR-0007)
36349	LCK-REG-261124-000033	BOOKED	Menunggu Pembayaran Online (Surabaya)	2026-11-24 07:46:02.277538+00	1	32	2026-11-24 07:46:02.277538+00	VERIFIED	Pesanan Online dibuat (Reguler) - Menunggu penyelesaian pembayaran online (batas waktu 15 menit) sebelum kurir ditugaskan
36347	LCK-SDY-261124-000025	BOOKED	Menunggu Pickup Kurir (Surabaya)	2026-11-24 07:04:56.271776+00	\N	32	2026-11-24 07:04:56.271776+00	VERIFIED	Pembayaran Online Lunas via Virtual Account BCA (Ref: PAY-BCA-896255) · Kurir pickup: Joko Susilo (KUR-0009)
36346	LCK-SDY-261124-000025	BOOKED	Menunggu Pickup Kurir (Surabaya)	2026-11-24 07:04:06.082232+00	2	32	2026-11-24 07:04:06.082233+00	VERIFIED	Order Online dibuat - Belum dipickup, kurir ditugaskan: Joko Susilo (KUR-0009)
36311	LCK-REG-261123-000786	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Bojonegoro)	2026-11-23 13:33:00+00	33	13	2026-11-23 13:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36183	LCK-KRG-261123-000745	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Jember)	2026-11-23 09:00:00+00	41	3	2026-11-23 09:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36153	LCK-REG-261123-000737	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-23 08:33:00+00	34	32	2026-11-23 08:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36015	LCK-REG-261123-000539	DITERIMA	Hub Kurir Surabaya Selatan	2026-11-16 03:11:28.481667+00	4	27	2026-11-23 02:24:54.570838+00	VERIFIED	\N
36047	LCK-EXP-261123-000661	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Banyuwangi)	2026-11-16 03:06:28.481667+00	4	6	2026-11-23 02:24:54.570861+00	VERIFIED	\N
36010	LCK-KRG-261123-000505	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Malang Kota)	2026-11-16 03:01:28.481667+00	4	20	2026-11-23 02:24:54.570835+00	VERIFIED	\N
36003	LCK-SDY-261123-000489	DITERIMA	DC Rungkut, Surabaya	2026-11-16 02:56:28.481667+00	4	32	2026-11-23 02:24:54.570831+00	VERIFIED	\N
36023	LCK-SDY-261123-000562	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-16 02:51:28.481667+00	4	8	2026-11-23 02:24:54.570845+00	VERIFIED	\N
36031	LCK-KRG-261123-000604	DITERIMA	Hub Regional Kediri	2026-11-16 02:46:28.481667+00	4	19	2026-11-23 02:24:54.570849+00	VERIFIED	\N
36000	LCK-EXP-261123-000463	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Banyuwangi	2026-11-16 02:26:28.481667+00	4	6	2026-11-23 02:24:54.570829+00	VERIFIED	\N
36030	LCK-REG-261123-000596	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-16 01:26:28.481667+00	4	32	2026-11-23 02:24:54.570849+00	VERIFIED	\N
36020	LCK-KRG-261123-000554	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-16 01:26:28.481667+00	4	32	2026-11-23 02:24:54.570843+00	VERIFIED	\N
36049	LCK-SDY-261123-000687	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-16 00:26:28.481667+00	4	8	2026-11-23 02:24:54.570862+00	VERIFIED	\N
36025	LCK-REG-261123-000570	DISIMPAN	Hub Kurir Sidoarjo	2026-11-16 00:26:28.481667+00	4	8	2026-11-23 02:24:54.570846+00	VERIFIED	\N
36046	LCK-EXP-261123-000661	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Banyuwangi	2026-11-15 23:26:28.481667+00	4	6	2026-11-23 02:24:54.57086+00	VERIFIED	\N
36039	LCK-REG-261123-000638	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-15 23:26:28.481667+00	4	14	2026-11-23 02:24:54.570854+00	VERIFIED	\N
36029	LCK-REG-261123-000596	DITERIMA	Hub Regional Jember	2026-11-15 20:26:28.481667+00	4	3	2026-11-23 02:24:54.570848+00	VERIFIED	\N
36009	LCK-KRG-261123-000505	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-15 20:26:28.481667+00	4	20	2026-11-23 02:24:54.570835+00	VERIFIED	\N
36024	LCK-REG-261123-000570	DITERIMA	Hub Kurir Sidoarjo	2026-11-15 18:26:28.481667+00	4	8	2026-11-23 02:24:54.570845+00	VERIFIED	\N
36038	LCK-REG-261123-000638	DITERIMA	Hub Kurir Surabaya Selatan	2026-11-15 17:26:28.481667+00	4	27	2026-11-23 02:24:54.570853+00	VERIFIED	\N
36011	LCK-REG-261123-000513	DITERIMA	DC Rungkut, Surabaya	2026-11-15 17:26:28.481667+00	4	32	2026-11-23 02:24:54.570836+00	VERIFIED	\N
36048	LCK-SDY-261123-000687	DITERIMA	DC Rungkut, Surabaya	2026-11-15 16:26:28.481667+00	4	32	2026-11-23 02:24:54.570862+00	VERIFIED	\N
36021	LCK-SDY-261123-000562	DITERIMA	DC Rungkut, Surabaya	2026-11-15 13:26:28.481667+00	4	32	2026-11-23 02:24:54.570843+00	VERIFIED	\N
36032	LCK-REG-261123-000612	DITERIMA	DC Rungkut, Surabaya	2026-11-15 12:26:28.481667+00	4	32	2026-11-23 02:24:54.57085+00	VERIFIED	\N
36001	LCK-REG-261123-000471	DITERIMA	Hub Kurir Sidoarjo	2026-11-15 09:26:28.481667+00	4	8	2026-11-23 02:24:54.57083+00	VERIFIED	\N
36246	LCK-SDY-261122-000365	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-22 03:00:00+00	27	8	2026-11-22 03:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36286	LCK-REG-261121-000333	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-21 07:33:00+00	4	32	2026-11-21 07:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36133	LCK-REG-261120-000227	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Kediri)	2026-11-20 06:44:00+00	36	19	2026-11-20 06:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36167	LCK-SDY-261119-000188	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-19 09:22:00+00	2	14	2026-11-19 09:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36334	LCK-SDY-261118-000122	SELESAI	Diterima Penerima di Gresik	2026-11-18 09:33:00+00	5	14	2026-11-18 09:33:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36266	LCK-REG-261118-000106	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-18 05:44:00+00	31	19	2026-11-18 05:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36232	LCK-EXP-261118-000098	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Madura, Pamekasan)	2026-11-18 05:22:00+00	35	17	2026-11-18 05:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36034	LCK-REG-261123-000612	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-16 02:36:28.481667+00	4	8	2026-11-23 02:24:54.570851+00	VERIFIED	\N
35999	LCK-EXP-261123-000463	DISIMPAN	Terminal Kargo Tanjung Perak	2026-11-15 15:26:28.481667+00	4	31	2026-11-23 02:24:54.570829+00	VERIFIED	\N
35993	LCK-SDY-261123-000448	SELESAI	Diterima Penerima di Sidoarjo	2026-11-16 01:26:28.481667+00	4	8	2026-11-23 02:24:54.570825+00	VERIFIED	\N
35992	LCK-SDY-261123-000448	DIKIRIM	DC Rungkut, Surabaya	2026-11-15 22:26:28.481667+00	4	8	2026-11-23 02:24:54.570824+00	VERIFIED	\N
35991	LCK-SDY-261123-000448	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-15 13:26:28.481667+00	4	8	2026-11-23 02:24:54.570824+00	VERIFIED	\N
35990	LCK-SDY-261123-000448	DISIMPAN	DC Rungkut, Surabaya	2026-11-15 03:26:28.481667+00	4	32	2026-11-23 02:24:54.570823+00	VERIFIED	\N
35989	LCK-SDY-261123-000448	DITERIMA	DC Rungkut, Surabaya	2026-11-14 23:26:28.481667+00	4	32	2026-11-23 02:24:54.570822+00	VERIFIED	\N
36354	LCK-EXP-261127-000022	DITERIMA	DC Rungkut, Surabaya	2026-11-26 19:38:25.165867+00	\N	32	2026-11-26 19:38:25.165867+00	VERIFIED	Pembayaran Online Lunas via QRIS LacakIn (Ref: PAY-QRIS-905142) - Kurir wilayah Surabaya ditugaskan menjemput paket menuju gerai asal: Agus Setiawan (KUR-0002)
36353	LCK-EXP-261127-000022	DITERIMA	DC Rungkut, Surabaya	2026-11-26 19:38:23.316594+00	1	32	2026-11-26 19:38:23.316595+00	VERIFIED	Pesanan diterima di DC Rungkut, Surabaya (Express 1 kg)
36352	LCK-REG-261127-000014	BOOKED	Menunggu Penjemputan Kurir (Surabaya)	2026-11-26 19:22:01.660338+00	\N	32	2026-11-26 19:22:01.660338+00	VERIFIED	Pembayaran Online Lunas via QRIS LacakIn (Ref: PAY-QRIS-921635) - Kurir wilayah Surabaya ditugaskan menjemput paket menuju gerai asal: Agus Setiawan (KUR-0002)
36351	LCK-REG-261127-000014	BOOKED	Menunggu Pembayaran Online (Surabaya)	2026-11-26 19:21:46.828529+00	1	32	2026-11-26 19:21:46.828529+00	VERIFIED	Pesanan Online dibuat (Reguler) - Menunggu penyelesaian pembayaran online (batas waktu 15 menit) sebelum kurir ditugaskan
36355	LCK-EXP-261207-000017	DITERIMA	DC Rungkut, Surabaya	2026-12-07 09:52:42.190049+00	1	32	2026-12-07 09:52:42.19005+00	NONE	Pesanan diterima di DC Rungkut, Surabaya (Express 3 kg)
36356	LCK-REG-261210-000012	BOOKED	Menunggu Pembayaran Online (Surabaya)	2026-12-10 10:54:55.68978+00	1	32	2026-12-10 10:54:55.68978+00	NONE	Pesanan Online dibuat (Reguler) - Menunggu penyelesaian pembayaran online (batas waktu 15 menit) sebelum kurir ditugaskan
36357	LCK-REG-261210-000012	BOOKED	Menunggu Penjemputan Kurir (Surabaya)	2026-12-10 10:55:00.605143+00	\N	32	2026-12-10 10:55:00.605143+00	NONE	Pembayaran Online Lunas via QRIS LacakIn (Ref: PAY-QRIS-100572) - Kurir wilayah Surabaya ditugaskan menjemput paket menuju gerai asal: Agus Setiawan (KUR-0002)
36085	LCK-REG-261123-000711	DITERIMA	Hub Regional Singosari, Malang	2026-11-23 02:57:52.947324+00	1	1	2026-11-23 02:57:52.947324+00	VERIFIED	Order dibuat (LOKET) - Reguler 3 kg
36052	LCK-REG-261123-000703	DITERIMA	Hub Regional Singosari, Malang	2026-11-23 02:40:53.025212+00	1	1	2026-11-23 02:40:53.025212+00	VERIFIED	Order dibuat (LOKET) - Reguler 3 kg
36051	LCK-REG-261123-000695	DITERIMA	DC Rungkut, Surabaya	2026-11-16 04:11:09.748005+00	4	3	2026-11-23 02:24:54.570864+00	VERIFIED	\N
36050	LCK-REG-261123-000679	DITERIMA	DC Rungkut, Surabaya	2026-11-16 03:16:28.481667+00	4	8	2026-11-23 02:24:54.570863+00	VERIFIED	\N
36012	LCK-REG-261123-000513	DALAM_PERJALANAN	Terminal Kargo Juanda (SUB)	2026-11-16 01:56:28.481667+00	4	8	2026-11-23 02:24:54.570836+00	VERIFIED	\N
36002	LCK-REG-261123-000471	DISIMPAN	DC Rungkut, Surabaya	2026-11-16 00:26:28.481667+00	4	8	2026-11-23 02:24:54.57083+00	VERIFIED	\N
36033	LCK-REG-261123-000612	DALAM_PERJALANAN	DC Rungkut, Surabaya	2026-11-15 23:26:28.481667+00	4	8	2026-11-23 02:24:54.570851+00	VERIFIED	\N
36022	LCK-SDY-261123-000562	DALAM_PERJALANAN	DC Rungkut, Surabaya	2026-11-15 23:26:28.481667+00	4	8	2026-11-23 02:24:54.570844+00	VERIFIED	\N
35996	LCK-KRG-261123-000455	DALAM_PERJALANAN	Terminal Kargo Juanda (SUB)	2026-11-15 21:26:28.481667+00	4	32	2026-11-23 02:24:54.570827+00	VERIFIED	\N
36019	LCK-KRG-261123-000554	DITERIMA	DC Rungkut, Surabaya	2026-11-15 19:26:28.481667+00	4	20	2026-11-23 02:24:54.570842+00	VERIFIED	\N
36045	LCK-EXP-261123-000661	DITERIMA	DC Rungkut, Surabaya	2026-11-15 11:26:28.481667+00	4	31	2026-11-23 02:24:54.570858+00	VERIFIED	\N
36008	LCK-KRG-261123-000505	DITERIMA	DC Rungkut, Surabaya	2026-11-15 08:26:28.481667+00	4	19	2026-11-23 02:24:54.570834+00	VERIFIED	\N
35994	LCK-KRG-261123-000455	DITERIMA	Hub Kurir Malang Kota	2026-11-15 07:26:28.481667+00	4	20	2026-11-23 02:24:54.570826+00	VERIFIED	\N
36004	LCK-REG-261123-000497	DITERIMA	DC Rungkut, Surabaya	2026-11-14 21:26:28.481667+00	4	3	2026-11-23 02:24:54.570832+00	NONE	\N
36026	LCK-EXP-261123-000588	DITERIMA	DC Rungkut, Surabaya	2026-11-15 01:26:28.481667+00	4	28	2026-11-23 02:24:54.570846+00	NONE	\N
36043	LCK-KRG-261123-000653	DALAM_PERJALANAN	Terminal Kargo Juanda (SUB)	2026-11-15 09:26:28.481667+00	4	32	2026-11-23 02:24:54.570856+00	NONE	\N
36152	LCK-REG-261123-000737	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-23 07:33:00+00	29	32	2026-11-23 07:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36162	LCK-REG-261120-000235	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Madiun	2026-11-20 06:11:00+00	32	25	2026-11-20 06:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36138	LCK-KRG-261119-000170	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Jember)	2026-11-19 09:00:00+00	39	3	2026-11-19 09:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36143	LCK-SDY-261118-000130	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-18 12:11:00+00	5	8	2026-11-18 12:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36148	LCK-REG-261117-000016	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Surabaya Selatan)	2026-11-17 05:22:00+00	33	27	2026-11-17 05:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36122	LCK-REG-261123-000729	SELESAI	Diterima Penerima di Sidoarjo	2026-11-23 08:11:00+00	33	8	2026-11-23 08:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36121	LCK-REG-261123-000729	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-23 07:11:00+00	33	8	2026-11-23 07:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36151	LCK-REG-261123-000737	DISIMPAN	Loket Lowokwaru, Malang	2026-11-23 06:18:00+00	29	21	2026-11-23 06:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36120	LCK-REG-261123-000729	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-23 06:11:00+00	3	8	2026-11-23 06:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36150	LCK-REG-261123-000737	DITERIMA	Loket Lowokwaru, Malang	2026-11-23 05:33:00+00	29	21	2026-11-23 05:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36119	LCK-REG-261123-000729	DISIMPAN	DC Rungkut, Surabaya	2026-11-23 04:56:00+00	3	32	2026-11-23 04:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36118	LCK-REG-261123-000729	DITERIMA	DC Rungkut, Surabaya	2026-11-23 04:11:00+00	3	32	2026-11-23 04:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36157	LCK-EXP-261122-000407	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-22 10:44:00+00	30	19	2026-11-22 10:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36126	LCK-REG-261122-000399	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Malang Kota)	2026-11-22 10:22:00+00	34	20	2026-11-22 10:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36156	LCK-EXP-261122-000407	DISIMPAN	Hub Regional Singosari, Malang	2026-11-22 09:29:00+00	30	1	2026-11-22 09:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36125	LCK-REG-261122-000399	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-22 09:22:00+00	4	20	2026-11-22 09:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36155	LCK-EXP-261122-000407	DITERIMA	Hub Regional Singosari, Malang	2026-11-22 08:44:00+00	30	1	2026-11-22 08:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (EXP)
36124	LCK-REG-261122-000399	DISIMPAN	Loket Gubeng, Surabaya	2026-11-22 08:07:00+00	4	30	2026-11-22 08:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36123	LCK-REG-261122-000399	DITERIMA	Loket Gubeng, Surabaya	2026-11-22 07:22:00+00	4	30	2026-11-22 07:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36129	LCK-EXP-261121-000358	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-21 12:33:00+00	24	14	2026-11-21 12:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36128	LCK-EXP-261121-000358	DISIMPAN	Hub Kurir Surabaya Selatan	2026-11-21 11:18:00+00	24	27	2026-11-21 11:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36127	LCK-EXP-261121-000358	DITERIMA	Hub Kurir Surabaya Selatan	2026-11-21 10:33:00+00	24	27	2026-11-21 10:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (EXP)
36159	LCK-KRG-261121-000291	DISIMPAN	Hub Kurir Sidoarjo	2026-11-21 01:45:00+00	31	8	2026-11-21 01:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36158	LCK-KRG-261121-000291	DITERIMA	Hub Kurir Sidoarjo	2026-11-21 01:00:00+00	31	8	2026-11-21 01:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36134	LCK-REG-261120-000227	SELESAI	Diterima Penerima di Kediri	2026-11-20 07:44:00+00	36	19	2026-11-20 07:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36132	LCK-REG-261120-000227	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-20 05:44:00+00	25	19	2026-11-20 05:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36161	LCK-REG-261120-000235	DISIMPAN	Loket Tandes, Surabaya	2026-11-20 04:56:00+00	32	28	2026-11-20 04:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36131	LCK-REG-261120-000227	DISIMPAN	DC Rungkut, Surabaya	2026-11-20 04:29:00+00	25	32	2026-11-20 04:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36160	LCK-REG-261120-000235	DITERIMA	Loket Tandes, Surabaya	2026-11-20 04:11:00+00	32	28	2026-11-20 04:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36130	LCK-REG-261120-000227	DITERIMA	DC Rungkut, Surabaya	2026-11-20 03:44:00+00	25	32	2026-11-20 03:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36139	LCK-KRG-261119-000170	SELESAI	Diterima Penerima di Jember	2026-11-19 10:00:00+00	39	3	2026-11-19 10:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36137	LCK-KRG-261119-000170	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-19 08:00:00+00	26	3	2026-11-19 08:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36136	LCK-KRG-261119-000170	DISIMPAN	DC Rungkut, Surabaya	2026-11-19 06:45:00+00	26	32	2026-11-19 06:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36135	LCK-KRG-261119-000170	DITERIMA	DC Rungkut, Surabaya	2026-11-19 06:00:00+00	26	32	2026-11-19 06:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36144	LCK-SDY-261118-000130	SELESAI	Diterima Penerima di Sidoarjo	2026-11-18 13:11:00+00	5	8	2026-11-18 13:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36142	LCK-SDY-261118-000130	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-18 11:11:00+00	27	8	2026-11-18 11:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36141	LCK-SDY-261118-000130	DISIMPAN	DC Rungkut, Surabaya	2026-11-18 09:56:00+00	27	32	2026-11-18 09:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36140	LCK-SDY-261118-000130	DITERIMA	DC Rungkut, Surabaya	2026-11-18 09:11:00+00	27	32	2026-11-18 09:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36149	LCK-REG-261117-000016	SELESAI	Diterima Penerima di Surabaya	2026-11-17 06:22:00+00	33	27	2026-11-17 06:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36147	LCK-REG-261117-000016	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Surabaya Selatan	2026-11-17 04:22:00+00	28	27	2026-11-17 04:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36146	LCK-REG-261117-000016	DISIMPAN	Loket Sidoarjo Kota	2026-11-17 03:07:00+00	28	9	2026-11-17 03:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36145	LCK-REG-261117-000016	DITERIMA	Loket Sidoarjo Kota	2026-11-17 02:22:00+00	28	9	2026-11-17 02:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36190	LCK-SDY-261120-000243	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-20 07:33:00+00	27	8	2026-11-20 07:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36196	LCK-REG-261119-000196	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Kediri)	2026-11-19 11:44:00+00	33	19	2026-11-19 11:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36195	LCK-REG-261119-000196	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-19 10:44:00+00	28	19	2026-11-19 10:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36173	LCK-REG-261118-000148	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Bojonegoro)	2026-11-18 13:33:00+00	33	13	2026-11-18 13:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36201	LCK-KRG-261118-000080	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Jember)	2026-11-18 04:00:00+00	38	3	2026-11-18 04:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36179	LCK-REG-261117-000024	SELESAI	Diterima Penerima di Surabaya	2026-11-17 07:44:00+00	34	32	2026-11-17 07:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36206	LCK-EXP-261117-000032	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Banyuwangi)	2026-11-17 07:11:00+00	35	6	2026-11-17 07:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36182	LCK-KRG-261123-000745	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-23 08:00:00+00	24	3	2026-11-23 08:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36181	LCK-KRG-261123-000745	DISIMPAN	Hub Transit Probolinggo	2026-11-23 06:45:00+00	24	22	2026-11-23 06:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36180	LCK-KRG-261123-000745	DITERIMA	Hub Transit Probolinggo	2026-11-23 06:00:00+00	24	22	2026-11-23 06:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36186	LCK-REG-261122-000415	DISIMPAN	DC Rungkut, Surabaya	2026-11-22 09:56:00+00	25	32	2026-11-22 09:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36185	LCK-REG-261122-000415	DITERIMA	DC Rungkut, Surabaya	2026-11-22 09:11:00+00	25	32	2026-11-22 09:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36187	LCK-REG-261121-000309	DITERIMA	Loket Gubeng, Surabaya	2026-11-21 02:22:00+00	26	30	2026-11-21 02:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36192	LCK-SDY-261120-000243	GAGAL_KIRIM	Penerima Tidak di Tempat (Hub Kurir Sidoarjo)	2026-11-20 09:33:00+00	5	8	2026-11-20 09:33:00+00	VERIFIED	Rumah kosong, dijadwalkan ulang
36191	LCK-SDY-261120-000243	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-20 08:33:00+00	5	8	2026-11-20 08:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36164	LCK-REG-261120-000235	SELESAI	Diterima Penerima di Madiun	2026-11-20 08:11:00+00	41	25	2026-11-20 08:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36163	LCK-REG-261120-000235	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Madiun)	2026-11-20 07:11:00+00	41	25	2026-11-20 07:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36189	LCK-SDY-261120-000243	DISIMPAN	DC Rungkut, Surabaya	2026-11-20 06:18:00+00	27	32	2026-11-20 06:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36188	LCK-SDY-261120-000243	DITERIMA	DC Rungkut, Surabaya	2026-11-20 05:33:00+00	27	32	2026-11-20 05:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36197	LCK-REG-261119-000196	SELESAI	Diterima Penerima di Kediri	2026-11-19 12:44:00+00	33	19	2026-11-19 12:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36169	LCK-SDY-261119-000188	SELESAI	Diterima Penerima di Gresik	2026-11-19 11:22:00+00	5	14	2026-11-19 11:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36168	LCK-SDY-261119-000188	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-19 10:22:00+00	5	14	2026-11-19 10:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36194	LCK-REG-261119-000196	DISIMPAN	DC Rungkut, Surabaya	2026-11-19 09:29:00+00	28	32	2026-11-19 09:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36193	LCK-REG-261119-000196	DITERIMA	DC Rungkut, Surabaya	2026-11-19 08:44:00+00	28	32	2026-11-19 08:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36166	LCK-SDY-261119-000188	DISIMPAN	DC Rungkut, Surabaya	2026-11-19 08:07:00+00	2	32	2026-11-19 08:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36165	LCK-SDY-261119-000188	DITERIMA	DC Rungkut, Surabaya	2026-11-19 07:22:00+00	2	32	2026-11-19 07:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36174	LCK-REG-261118-000148	SELESAI	Diterima Penerima di Bojonegoro	2026-11-18 14:33:00+00	33	13	2026-11-18 14:33:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36172	LCK-REG-261118-000148	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Bojonegoro	2026-11-18 12:33:00+00	3	13	2026-11-18 12:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36171	LCK-REG-261118-000148	DISIMPAN	DC Rungkut, Surabaya	2026-11-18 11:18:00+00	3	32	2026-11-18 11:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36170	LCK-REG-261118-000148	DITERIMA	DC Rungkut, Surabaya	2026-11-18 10:33:00+00	3	32	2026-11-18 10:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36202	LCK-KRG-261118-000080	SELESAI	Diterima Penerima di Jember	2026-11-18 05:00:00+00	38	3	2026-11-18 05:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36200	LCK-KRG-261118-000080	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-18 03:00:00+00	29	3	2026-11-18 03:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36199	LCK-KRG-261118-000080	DISIMPAN	DC Rungkut, Surabaya	2026-11-18 01:45:00+00	29	32	2026-11-18 01:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36198	LCK-KRG-261118-000080	DITERIMA	DC Rungkut, Surabaya	2026-11-18 01:00:00+00	29	32	2026-11-18 01:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36207	LCK-EXP-261117-000032	SELESAI	Diterima Penerima di Banyuwangi	2026-11-17 08:11:00+00	35	6	2026-11-17 08:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36178	LCK-REG-261117-000024	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-17 06:44:00+00	34	32	2026-11-17 06:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36205	LCK-EXP-261117-000032	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Banyuwangi	2026-11-17 06:11:00+00	30	6	2026-11-17 06:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36177	LCK-REG-261117-000024	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-17 05:44:00+00	4	32	2026-11-17 05:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36204	LCK-EXP-261117-000032	DISIMPAN	Terminal Kargo Tanjung Perak	2026-11-17 04:56:00+00	30	31	2026-11-17 04:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36176	LCK-REG-261117-000024	DISIMPAN	Hub Transit Pandaan	2026-11-17 04:29:00+00	4	7	2026-11-17 04:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36203	LCK-EXP-261117-000032	DITERIMA	Terminal Kargo Tanjung Perak	2026-11-17 04:11:00+00	30	31	2026-11-17 04:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (EXP)
36175	LCK-REG-261117-000024	DITERIMA	Hub Transit Pandaan	2026-11-17 03:44:00+00	4	7	2026-11-17 03:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36241	LCK-REG-261123-000760	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-23 10:44:00+00	26	32	2026-11-23 10:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36252	LCK-REG-261121-000325	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-21 07:11:00+00	33	8	2026-11-21 07:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36222	LCK-KRG-261120-000250	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Cross-Dock Mojokerto)	2026-11-20 09:00:00+00	39	11	2026-11-20 09:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36227	LCK-REG-261119-000204	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Madiun)	2026-11-19 12:11:00+00	34	25	2026-11-19 12:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36237	LCK-REG-261117-000040	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Bojonegoro)	2026-11-17 08:33:00+00	36	13	2026-11-17 08:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36242	LCK-REG-261123-000760	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-23 11:44:00+00	37	32	2026-11-23 11:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36212	LCK-REG-261123-000752	SELESAI	Diterima Penerima di Surabaya	2026-11-23 11:22:00+00	36	27	2026-11-23 11:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36211	LCK-REG-261123-000752	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Surabaya Selatan)	2026-11-23 10:22:00+00	36	27	2026-11-23 10:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36240	LCK-REG-261123-000760	DISIMPAN	Hub Transit Pandaan	2026-11-23 09:29:00+00	26	7	2026-11-23 09:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36210	LCK-REG-261123-000752	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Surabaya Selatan	2026-11-23 09:22:00+00	31	27	2026-11-23 09:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36239	LCK-REG-261123-000760	DITERIMA	Hub Transit Pandaan	2026-11-23 08:44:00+00	26	7	2026-11-23 08:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36209	LCK-REG-261123-000752	DISIMPAN	Loket Sidoarjo Kota	2026-11-23 08:07:00+00	31	9	2026-11-23 08:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36208	LCK-REG-261123-000752	DITERIMA	Loket Sidoarjo Kota	2026-11-23 07:22:00+00	31	9	2026-11-23 07:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36213	LCK-REG-261122-000423	DITERIMA	Loket Lowokwaru, Malang	2026-11-22 10:33:00+00	32	21	2026-11-22 10:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36247	LCK-SDY-261122-000365	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-22 04:00:00+00	5	8	2026-11-22 04:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36245	LCK-SDY-261122-000365	DISIMPAN	DC Rungkut, Surabaya	2026-11-22 01:45:00+00	27	32	2026-11-22 01:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36244	LCK-SDY-261122-000365	DITERIMA	DC Rungkut, Surabaya	2026-11-22 01:00:00+00	27	32	2026-11-22 01:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36218	LCK-SDY-261121-000317	SELESAI	Diterima Penerima di Gresik	2026-11-21 07:44:00+00	5	14	2026-11-21 07:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36217	LCK-SDY-261121-000317	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-21 06:44:00+00	5	14	2026-11-21 06:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36251	LCK-REG-261121-000325	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-21 06:11:00+00	28	8	2026-11-21 06:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36216	LCK-SDY-261121-000317	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-21 05:44:00+00	2	14	2026-11-21 05:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36250	LCK-REG-261121-000325	DISIMPAN	DC Rungkut, Surabaya	2026-11-21 04:56:00+00	28	32	2026-11-21 04:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36215	LCK-SDY-261121-000317	DISIMPAN	DC Rungkut, Surabaya	2026-11-21 04:29:00+00	2	32	2026-11-21 04:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36249	LCK-REG-261121-000325	DITERIMA	DC Rungkut, Surabaya	2026-11-21 04:11:00+00	28	32	2026-11-21 04:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36214	LCK-SDY-261121-000317	DITERIMA	DC Rungkut, Surabaya	2026-11-21 03:44:00+00	2	32	2026-11-21 03:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36223	LCK-KRG-261120-000250	SELESAI	Diterima Penerima di Mojokerto	2026-11-20 10:00:00+00	39	11	2026-11-20 10:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36221	LCK-KRG-261120-000250	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Cross-Dock Mojokerto	2026-11-20 08:00:00+00	3	11	2026-11-20 08:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36220	LCK-KRG-261120-000250	DISIMPAN	Hub Kurir Sidoarjo	2026-11-20 06:45:00+00	3	8	2026-11-20 06:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36219	LCK-KRG-261120-000250	DITERIMA	Hub Kurir Sidoarjo	2026-11-20 06:00:00+00	3	8	2026-11-20 06:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36228	LCK-REG-261119-000204	SELESAI	Diterima Penerima di Madiun	2026-11-19 13:11:00+00	34	25	2026-11-19 13:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36226	LCK-REG-261119-000204	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Madiun	2026-11-19 11:11:00+00	4	25	2026-11-19 11:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36225	LCK-REG-261119-000204	DISIMPAN	Loket Tandes, Surabaya	2026-11-19 09:56:00+00	4	28	2026-11-19 09:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36224	LCK-REG-261119-000204	DITERIMA	Loket Tandes, Surabaya	2026-11-19 09:11:00+00	4	28	2026-11-19 09:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36233	LCK-EXP-261118-000098	GAGAL_KIRIM	Penerima Tidak di Tempat (Hub Regional Madura, Pamekasan)	2026-11-18 06:22:00+00	35	17	2026-11-18 06:22:00+00	VERIFIED	Rumah kosong, dijadwalkan ulang
36231	LCK-EXP-261118-000098	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Madura, Pamekasan	2026-11-18 04:22:00+00	24	17	2026-11-18 04:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36230	LCK-EXP-261118-000098	DISIMPAN	Loket Wonokromo, Surabaya	2026-11-18 03:07:00+00	24	29	2026-11-18 03:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36229	LCK-EXP-261118-000098	DITERIMA	Loket Wonokromo, Surabaya	2026-11-18 02:22:00+00	24	29	2026-11-18 02:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (EXP)
36238	LCK-REG-261117-000040	SELESAI	Diterima Penerima di Bojonegoro	2026-11-17 09:33:00+00	36	13	2026-11-17 09:33:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36236	LCK-REG-261117-000040	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Bojonegoro	2026-11-17 07:33:00+00	25	13	2026-11-17 07:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36235	LCK-REG-261117-000040	DISIMPAN	DC Rungkut, Surabaya	2026-11-17 06:18:00+00	25	32	2026-11-17 06:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36234	LCK-REG-261117-000040	DITERIMA	DC Rungkut, Surabaya	2026-11-17 05:33:00+00	25	32	2026-11-17 05:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36282	LCK-REG-261122-000373	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Surabaya Selatan)	2026-11-22 05:22:00+00	33	27	2026-11-22 05:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36285	LCK-REG-261121-000333	DISIMPAN	Loket Lowokwaru, Malang	2026-11-21 06:18:00+00	4	21	2026-11-21 06:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36291	LCK-EXP-261120-000276	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Kediri)	2026-11-20 11:44:00+00	35	19	2026-11-20 11:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36262	LCK-EXP-261119-000212	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-19 13:33:00+00	35	14	2026-11-19 13:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36296	LCK-KRG-261119-000154	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Cross-Dock Mojokerto)	2026-11-19 04:00:00+00	38	11	2026-11-19 04:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36267	LCK-REG-261118-000106	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Kediri)	2026-11-18 06:44:00+00	36	19	2026-11-18 06:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36272	LCK-KRG-261117-000057	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Jember)	2026-11-17 09:00:00+00	41	3	2026-11-17 09:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36277	LCK-SDY-261123-000778	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-23 12:11:00+00	5	14	2026-11-23 12:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36276	LCK-SDY-261123-000778	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-23 11:11:00+00	2	14	2026-11-23 11:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36275	LCK-SDY-261123-000778	DISIMPAN	DC Rungkut, Surabaya	2026-11-23 09:56:00+00	2	32	2026-11-23 09:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36274	LCK-SDY-261123-000778	DITERIMA	DC Rungkut, Surabaya	2026-11-23 09:11:00+00	2	32	2026-11-23 09:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36283	LCK-REG-261122-000373	SELESAI	Diterima Penerima di Surabaya	2026-11-22 06:22:00+00	33	27	2026-11-22 06:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36281	LCK-REG-261122-000373	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Surabaya Selatan	2026-11-22 04:22:00+00	3	27	2026-11-22 04:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36280	LCK-REG-261122-000373	DISIMPAN	Loket Sidoarjo Kota	2026-11-22 03:07:00+00	3	9	2026-11-22 03:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36279	LCK-REG-261122-000373	DITERIMA	Loket Sidoarjo Kota	2026-11-22 02:22:00+00	3	9	2026-11-22 02:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36287	LCK-REG-261121-000333	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-21 08:33:00+00	34	32	2026-11-21 08:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36253	LCK-REG-261121-000325	SELESAI	Diterima Penerima di Sidoarjo	2026-11-21 08:11:00+00	33	8	2026-11-21 08:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36284	LCK-REG-261121-000333	DITERIMA	Loket Lowokwaru, Malang	2026-11-21 05:33:00+00	4	21	2026-11-21 05:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36292	LCK-EXP-261120-000276	SELESAI	Diterima Penerima di Kediri	2026-11-20 12:44:00+00	35	19	2026-11-20 12:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36290	LCK-EXP-261120-000276	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-20 10:44:00+00	24	19	2026-11-20 10:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36257	LCK-REG-261120-000268	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Malang Kota)	2026-11-20 10:22:00+00	34	20	2026-11-20 10:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36289	LCK-EXP-261120-000276	DISIMPAN	Hub Regional Singosari, Malang	2026-11-20 09:29:00+00	24	1	2026-11-20 09:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36256	LCK-REG-261120-000268	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-20 09:22:00+00	29	20	2026-11-20 09:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36288	LCK-EXP-261120-000276	DITERIMA	Hub Regional Singosari, Malang	2026-11-20 08:44:00+00	24	1	2026-11-20 08:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (EXP)
36255	LCK-REG-261120-000268	DISIMPAN	Loket Gubeng, Surabaya	2026-11-20 08:07:00+00	29	30	2026-11-20 08:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36254	LCK-REG-261120-000268	DITERIMA	Loket Gubeng, Surabaya	2026-11-20 07:22:00+00	29	30	2026-11-20 07:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36263	LCK-EXP-261119-000212	SELESAI	Diterima Penerima di Gresik	2026-11-19 14:33:00+00	35	14	2026-11-19 14:33:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36261	LCK-EXP-261119-000212	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-19 12:33:00+00	30	14	2026-11-19 12:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36260	LCK-EXP-261119-000212	DISIMPAN	Hub Kurir Surabaya Selatan	2026-11-19 11:18:00+00	30	27	2026-11-19 11:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36259	LCK-EXP-261119-000212	DITERIMA	Hub Kurir Surabaya Selatan	2026-11-19 10:33:00+00	30	27	2026-11-19 10:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (EXP)
36297	LCK-KRG-261119-000154	SELESAI	Diterima Penerima di Mojokerto	2026-11-19 05:00:00+00	38	11	2026-11-19 05:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36295	LCK-KRG-261119-000154	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Cross-Dock Mojokerto	2026-11-19 03:00:00+00	25	11	2026-11-19 03:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36294	LCK-KRG-261119-000154	DISIMPAN	Hub Kurir Sidoarjo	2026-11-19 01:45:00+00	25	8	2026-11-19 01:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36293	LCK-KRG-261119-000154	DITERIMA	Hub Kurir Sidoarjo	2026-11-19 01:00:00+00	25	8	2026-11-19 01:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36268	LCK-REG-261118-000106	SELESAI	Diterima Penerima di Kediri	2026-11-18 07:44:00+00	36	19	2026-11-18 07:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36265	LCK-REG-261118-000106	DISIMPAN	DC Rungkut, Surabaya	2026-11-18 04:29:00+00	31	32	2026-11-18 04:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36264	LCK-REG-261118-000106	DITERIMA	DC Rungkut, Surabaya	2026-11-18 03:44:00+00	31	32	2026-11-18 03:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36273	LCK-KRG-261117-000057	SELESAI	Diterima Penerima di Jember	2026-11-17 10:00:00+00	41	3	2026-11-17 10:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36271	LCK-KRG-261117-000057	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-17 08:00:00+00	32	3	2026-11-17 08:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36270	LCK-KRG-261117-000057	DISIMPAN	DC Rungkut, Surabaya	2026-11-17 06:45:00+00	32	32	2026-11-17 06:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36269	LCK-KRG-261117-000057	DITERIMA	DC Rungkut, Surabaya	2026-11-17 06:00:00+00	32	32	2026-11-17 06:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36323	LCK-REG-261120-000284	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-20 12:11:00+00	36	8	2026-11-20 12:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36328	LCK-REG-261119-000162	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Malang Kota)	2026-11-19 05:22:00+00	41	20	2026-11-19 05:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36333	LCK-SDY-261118-000122	DIKIRIM	Kurir Menuju Alamat Penerima (Loket Gresik Kota)	2026-11-18 08:33:00+00	5	14	2026-11-18 08:33:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36332	LCK-SDY-261118-000122	DALAM_PERJALANAN	Transit Lintas Hub menuju Loket Gresik Kota	2026-11-18 07:33:00+00	2	14	2026-11-18 07:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36338	LCK-REG-261117-000073	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Kediri)	2026-11-17 11:44:00+00	33	19	2026-11-17 11:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36337	LCK-REG-261117-000073	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Kediri	2026-11-17 10:44:00+00	3	19	2026-11-17 10:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36310	LCK-REG-261123-000786	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Bojonegoro	2026-11-23 12:33:00+00	28	13	2026-11-23 12:33:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36309	LCK-REG-261123-000786	DISIMPAN	DC Rungkut, Surabaya	2026-11-23 11:18:00+00	28	32	2026-11-23 11:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36308	LCK-REG-261123-000786	DITERIMA	DC Rungkut, Surabaya	2026-11-23 10:33:00+00	28	32	2026-11-23 10:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36342	LCK-KRG-261123-000430	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-23 03:00:00+00	4	3	2026-11-23 03:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36341	LCK-KRG-261123-000430	DISIMPAN	DC Rungkut, Surabaya	2026-11-23 01:45:00+00	4	32	2026-11-23 01:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36340	LCK-KRG-261123-000430	DITERIMA	DC Rungkut, Surabaya	2026-11-23 01:00:00+00	4	32	2026-11-23 01:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36316	LCK-REG-261122-000381	DIKIRIM	Kurir Menuju Alamat Penerima (DC Rungkut, Surabaya)	2026-11-22 06:44:00+00	34	32	2026-11-22 06:44:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36315	LCK-REG-261122-000381	DALAM_PERJALANAN	Transit Lintas Hub menuju DC Rungkut, Surabaya	2026-11-22 05:44:00+00	29	32	2026-11-22 05:44:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36314	LCK-REG-261122-000381	DISIMPAN	Hub Transit Pandaan	2026-11-22 04:29:00+00	29	7	2026-11-22 04:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36313	LCK-REG-261122-000381	DITERIMA	Hub Transit Pandaan	2026-11-22 03:44:00+00	29	7	2026-11-22 03:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36319	LCK-KRG-261121-000341	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Jember	2026-11-21 08:00:00+00	30	3	2026-11-21 08:00:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36318	LCK-KRG-261121-000341	DISIMPAN	Hub Transit Probolinggo	2026-11-21 06:45:00+00	30	22	2026-11-21 06:45:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36317	LCK-KRG-261121-000341	DITERIMA	Hub Transit Probolinggo	2026-11-21 06:00:00+00	30	22	2026-11-21 06:00:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (KRG)
36324	LCK-REG-261120-000284	SELESAI	Diterima Penerima di Sidoarjo	2026-11-20 13:11:00+00	36	8	2026-11-20 13:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36322	LCK-REG-261120-000284	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-20 11:11:00+00	31	8	2026-11-20 11:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36321	LCK-REG-261120-000284	DISIMPAN	DC Rungkut, Surabaya	2026-11-20 09:56:00+00	31	32	2026-11-20 09:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36320	LCK-REG-261120-000284	DITERIMA	DC Rungkut, Surabaya	2026-11-20 09:11:00+00	31	32	2026-11-20 09:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36329	LCK-REG-261119-000162	SELESAI	Diterima Penerima di Malang	2026-11-19 06:22:00+00	41	20	2026-11-19 06:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36327	LCK-REG-261119-000162	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Malang Kota	2026-11-19 04:22:00+00	32	20	2026-11-19 04:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36326	LCK-REG-261119-000162	DISIMPAN	Loket Gubeng, Surabaya	2026-11-19 03:07:00+00	32	30	2026-11-19 03:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36325	LCK-REG-261119-000162	DITERIMA	Loket Gubeng, Surabaya	2026-11-19 02:22:00+00	32	30	2026-11-19 02:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36302	LCK-REG-261118-000114	SELESAI	Diterima Penerima di Madiun	2026-11-18 08:11:00+00	37	25	2026-11-18 08:11:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36301	LCK-REG-261118-000114	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Madiun)	2026-11-18 07:11:00+00	37	25	2026-11-18 07:11:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36331	LCK-SDY-261118-000122	DISIMPAN	DC Rungkut, Surabaya	2026-11-18 06:18:00+00	2	32	2026-11-18 06:18:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36300	LCK-REG-261118-000114	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Regional Madiun	2026-11-18 06:11:00+00	26	25	2026-11-18 06:11:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36330	LCK-SDY-261118-000122	DITERIMA	DC Rungkut, Surabaya	2026-11-18 05:33:00+00	2	32	2026-11-18 05:33:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36299	LCK-REG-261118-000114	DISIMPAN	Loket Tandes, Surabaya	2026-11-18 04:56:00+00	26	28	2026-11-18 04:56:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36298	LCK-REG-261118-000114	DITERIMA	Loket Tandes, Surabaya	2026-11-18 04:11:00+00	26	28	2026-11-18 04:11:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36339	LCK-REG-261117-000073	SELESAI	Diterima Penerima di Kediri	2026-11-17 12:44:00+00	33	19	2026-11-17 12:44:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36307	LCK-SDY-261117-000065	SELESAI	Diterima Penerima di Sidoarjo	2026-11-17 11:22:00+00	5	8	2026-11-17 11:22:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36306	LCK-SDY-261117-000065	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Kurir Sidoarjo)	2026-11-17 10:22:00+00	5	8	2026-11-17 10:22:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
36336	LCK-REG-261117-000073	DISIMPAN	DC Rungkut, Surabaya	2026-11-17 09:29:00+00	3	32	2026-11-17 09:29:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36305	LCK-SDY-261117-000065	DALAM_PERJALANAN	Transit Lintas Hub menuju Hub Kurir Sidoarjo	2026-11-17 09:22:00+00	27	8	2026-11-17 09:22:00+00	VERIFIED	Armada line-haul berangkat menuju hub tujuan
36335	LCK-REG-261117-000073	DITERIMA	DC Rungkut, Surabaya	2026-11-17 08:44:00+00	3	32	2026-11-17 08:44:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (REG)
36304	LCK-SDY-261117-000065	DISIMPAN	DC Rungkut, Surabaya	2026-11-17 08:07:00+00	27	32	2026-11-17 08:07:00+00	VERIFIED	Paket disortir dan disimpan di gudang asal
36303	LCK-SDY-261117-000065	DITERIMA	DC Rungkut, Surabaya	2026-11-17 07:22:00+00	27	32	2026-11-17 07:22:00+00	VERIFIED	Paket terdaftar pada sistem LacakIn (SDY)
36344	LCK-KRG-261123-000430	SELESAI	Diterima Penerima di Jember	2026-11-23 05:00:00+00	40	3	2026-11-23 05:00:00+00	VERIFIED	Paket diterima dengan baik oleh penerima
36343	LCK-KRG-261123-000430	DIKIRIM	Kurir Menuju Alamat Penerima (Hub Regional Jember)	2026-11-23 04:00:00+00	40	3	2026-11-23 04:00:00+00	VERIFIED	Paket dibawa oleh kurir untuk pengantaran
\.


ALTER TABLE public.tracking_events ENABLE TRIGGER ALL;

--
-- Data for Name: proofs; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.proofs DISABLE TRIGGER ALL;

COPY public.proofs (id, shipment_code, event_id, object_key, sha256, mime_type, size_bytes, uploaded_by, taken_at, created_at, deleted_at) FROM stdin;
42	LCK-REG-261124-000033	36350	seed-proof-LCK-REG-261124-000033-36350-5c8d.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	38	2026-11-25 00:12:10.068097+00	2026-11-25 00:12:10.068097+00	\N
43	LCK-REG-261124-000033	36349	seed-proof-LCK-REG-261124-000033-36349-f2e0.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	1	2026-11-25 00:12:10.190653+00	2026-11-25 00:12:10.190653+00	\N
44	LCK-SDY-261124-000025	36347	seed-proof-LCK-SDY-261124-000025-36347-004c.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	40	2026-11-25 00:12:10.249743+00	2026-11-25 00:12:10.249743+00	\N
45	LCK-SDY-261124-000025	36346	seed-proof-LCK-SDY-261124-000025-36346-ff6f.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	2	2026-11-25 00:12:10.39737+00	2026-11-25 00:12:10.39737+00	\N
46	LCK-KRG-261124-000017	36345	seed-proof-LCK-KRG-261124-000017-36345-ff72.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	\N	2026-11-25 00:12:10.497343+00	2026-11-25 00:12:10.497343+00	\N
47	LCK-REG-261123-000786	36312	seed-proof-LCK-REG-261123-000786-36312-8a2a.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:10.604791+00	2026-11-25 00:12:10.604791+00	\N
48	LCK-REG-261123-000786	36311	seed-proof-LCK-REG-261123-000786-36311-45a6.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:10.887678+00	2026-11-25 00:12:10.887678+00	\N
49	LCK-SDY-261123-000778	36278	seed-proof-LCK-SDY-261123-000778-36278-d815.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:11.04047+00	2026-11-25 00:12:11.04047+00	\N
50	LCK-REG-261123-000760	36243	seed-proof-LCK-REG-261123-000760-36243-dc11.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	37	2026-11-25 00:12:11.196481+00	2026-11-25 00:12:11.196481+00	\N
51	LCK-REG-261123-000786	36310	seed-proof-LCK-REG-261123-000786-36310-fa5d.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	28	2026-11-25 00:12:11.483086+00	2026-11-25 00:12:11.483086+00	\N
52	LCK-SDY-261123-000778	36277	seed-proof-LCK-SDY-261123-000778-36277-12e0.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:11.549075+00	2026-11-25 00:12:11.549075+00	\N
53	LCK-REG-261123-000760	36242	seed-proof-LCK-REG-261123-000760-36242-83dc.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	37	2026-11-25 00:12:11.697354+00	2026-11-25 00:12:11.697354+00	\N
54	LCK-REG-261123-000752	36212	seed-proof-LCK-REG-261123-000752-36212-b930.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	36	2026-11-25 00:12:11.801507+00	2026-11-25 00:12:11.801507+00	\N
55	LCK-REG-261123-000786	36309	seed-proof-LCK-REG-261123-000786-36309-104e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:11.9863+00	2026-11-25 00:12:11.9863+00	\N
56	LCK-SDY-261123-000778	36276	seed-proof-LCK-SDY-261123-000778-36276-6882.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	2	2026-11-25 00:12:12.093658+00	2026-11-25 00:12:12.093659+00	\N
57	LCK-REG-261123-000760	36241	seed-proof-LCK-REG-261123-000760-36241-7151.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	26	2026-11-25 00:12:12.287448+00	2026-11-25 00:12:12.287448+00	\N
58	LCK-REG-261123-000786	36308	seed-proof-LCK-REG-261123-000786-36308-f179.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:12.443031+00	2026-11-25 00:12:12.443031+00	\N
59	LCK-REG-261123-000752	36211	seed-proof-LCK-REG-261123-000752-36211-fdeb.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	36	2026-11-25 00:12:12.59518+00	2026-11-25 00:12:12.59518+00	\N
60	LCK-KRG-261123-000745	36184	seed-proof-LCK-KRG-261123-000745-36184-6151.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	41	2026-11-25 00:12:12.789982+00	2026-11-25 00:12:12.789982+00	\N
61	LCK-SDY-261123-000778	36275	seed-proof-LCK-SDY-261123-000778-36275-0721.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:12.990629+00	2026-11-25 00:12:12.990629+00	\N
62	LCK-REG-261123-000737	36154	seed-proof-LCK-REG-261123-000737-36154-ec7a.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	34	2026-11-25 00:12:13.094922+00	2026-11-25 00:12:13.094922+00	\N
63	LCK-REG-261123-000760	36240	seed-proof-LCK-REG-261123-000760-36240-c372.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:13.282246+00	2026-11-25 00:12:13.282246+00	\N
64	LCK-REG-261123-000752	36210	seed-proof-LCK-REG-261123-000752-36210-3648.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	31	2026-11-25 00:12:13.388876+00	2026-11-25 00:12:13.388876+00	\N
65	LCK-SDY-261123-000778	36274	seed-proof-LCK-SDY-261123-000778-36274-5b0e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:13.583558+00	2026-11-25 00:12:13.583558+00	\N
66	LCK-KRG-261123-000745	36183	seed-proof-LCK-KRG-261123-000745-36183-6901.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	41	2026-11-25 00:12:13.771858+00	2026-11-25 00:12:13.771858+00	\N
67	LCK-REG-261123-000760	36239	seed-proof-LCK-REG-261123-000760-36239-d6c5.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:13.880537+00	2026-11-25 00:12:13.880537+00	\N
68	LCK-REG-261123-000737	36153	seed-proof-LCK-REG-261123-000737-36153-1eb8.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:13.991736+00	2026-11-25 00:12:13.991736+00	\N
69	LCK-REG-261123-000729	36122	seed-proof-LCK-REG-261123-000729-36122-5291.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:14.099379+00	2026-11-25 00:12:14.099379+00	\N
70	LCK-REG-261123-000752	36209	seed-proof-LCK-REG-261123-000752-36209-6326.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:14.287496+00	2026-11-25 00:12:14.287496+00	\N
71	LCK-KRG-261123-000745	36182	seed-proof-LCK-KRG-261123-000745-36182-ddaa.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	24	2026-11-25 00:12:14.39125+00	2026-11-25 00:12:14.39125+00	\N
72	LCK-REG-261123-000737	36152	seed-proof-LCK-REG-261123-000737-36152-13ae.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	29	2026-11-25 00:12:14.590585+00	2026-11-25 00:12:14.590585+00	\N
73	LCK-REG-261123-000752	36208	seed-proof-LCK-REG-261123-000752-36208-9028.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:14.814753+00	2026-11-25 00:12:14.814753+00	\N
74	LCK-REG-261123-000729	36121	seed-proof-LCK-REG-261123-000729-36121-a26e.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:14.935357+00	2026-11-25 00:12:14.935357+00	\N
75	LCK-KRG-261123-000745	36181	seed-proof-LCK-KRG-261123-000745-36181-d3ac.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:15.094051+00	2026-11-25 00:12:15.094051+00	\N
76	LCK-REG-261123-000737	36151	seed-proof-LCK-REG-261123-000737-36151-7dd0.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:15.297908+00	2026-11-25 00:12:15.297908+00	\N
77	LCK-REG-261123-000729	36120	seed-proof-LCK-REG-261123-000729-36120-742a.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	3	2026-11-25 00:12:15.431962+00	2026-11-25 00:12:15.431962+00	\N
78	LCK-KRG-261123-000745	36180	seed-proof-LCK-KRG-261123-000745-36180-97eb.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:15.542259+00	2026-11-25 00:12:15.542259+00	\N
79	LCK-REG-261123-000737	36150	seed-proof-LCK-REG-261123-000737-36150-d482.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:15.697566+00	2026-11-25 00:12:15.697566+00	\N
80	LCK-KRG-261123-000430	36344	seed-proof-LCK-KRG-261123-000430-36344-0639.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	40	2026-11-25 00:12:15.806881+00	2026-11-25 00:12:15.806881+00	\N
81	LCK-REG-261123-000729	36119	seed-proof-LCK-REG-261123-000729-36119-cb2d.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:15.89193+00	2026-11-25 00:12:15.89193+00	\N
82	LCK-REG-261123-000729	36118	seed-proof-LCK-REG-261123-000729-36118-35b6.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:15.975486+00	2026-11-25 00:12:15.975486+00	\N
83	LCK-KRG-261123-000430	36343	seed-proof-LCK-KRG-261123-000430-36343-8965.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	40	2026-11-25 00:12:16.058963+00	2026-11-25 00:12:16.058963+00	\N
84	LCK-KRG-261123-000430	36342	seed-proof-LCK-KRG-261123-000430-36342-1f84.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:16.196176+00	2026-11-25 00:12:16.196176+00	\N
85	LCK-REG-261123-000711	36085	seed-proof-LCK-REG-261123-000711-36085-5160.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	1	2026-11-25 00:12:16.275087+00	2026-11-25 00:12:16.275087+00	\N
86	LCK-REG-261123-000703	36052	seed-proof-LCK-REG-261123-000703-36052-5dd2.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	1	2026-11-25 00:12:16.452063+00	2026-11-25 00:12:16.452063+00	\N
87	LCK-KRG-261123-000430	36341	seed-proof-LCK-KRG-261123-000430-36341-3369.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:16.555883+00	2026-11-25 00:12:16.555883+00	\N
88	LCK-KRG-261123-000430	36340	seed-proof-LCK-KRG-261123-000430-36340-7fc4.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:16.689616+00	2026-11-25 00:12:16.689616+00	\N
89	LCK-EXP-261122-000407	36157	seed-proof-LCK-EXP-261122-000407-36157-1a44.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	30	2026-11-25 00:12:16.890105+00	2026-11-25 00:12:16.890105+00	\N
90	LCK-REG-261122-000423	36213	seed-proof-LCK-REG-261122-000423-36213-bbf8.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:16.963857+00	2026-11-25 00:12:16.963857+00	\N
91	LCK-REG-261122-000399	36126	seed-proof-LCK-REG-261122-000399-36126-4d30.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:17.049539+00	2026-11-25 00:12:17.049539+00	\N
92	LCK-REG-261122-000415	36186	seed-proof-LCK-REG-261122-000415-36186-e8f4.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:17.15161+00	2026-11-25 00:12:17.15161+00	\N
93	LCK-EXP-261122-000407	36156	seed-proof-LCK-EXP-261122-000407-36156-7d41.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:17.290218+00	2026-11-25 00:12:17.290218+00	\N
94	LCK-REG-261122-000399	36125	seed-proof-LCK-REG-261122-000399-36125-9cf9.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:17.44741+00	2026-11-25 00:12:17.44741+00	\N
95	LCK-REG-261122-000415	36185	seed-proof-LCK-REG-261122-000415-36185-acb6.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:17.525268+00	2026-11-25 00:12:17.525268+00	\N
96	LCK-EXP-261122-000407	36155	seed-proof-LCK-EXP-261122-000407-36155-3875.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:17.694836+00	2026-11-25 00:12:17.694837+00	\N
97	LCK-REG-261122-000399	36124	seed-proof-LCK-REG-261122-000399-36124-ca50.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:17.766111+00	2026-11-25 00:12:17.766111+00	\N
98	LCK-REG-261122-000399	36123	seed-proof-LCK-REG-261122-000399-36123-9173.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:17.894445+00	2026-11-25 00:12:17.894445+00	\N
99	LCK-REG-261122-000381	36316	seed-proof-LCK-REG-261122-000381-36316-70a7.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:17.966033+00	2026-11-25 00:12:17.966034+00	\N
100	LCK-REG-261122-000373	36283	seed-proof-LCK-REG-261122-000373-36283-6663.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:18.052097+00	2026-11-25 00:12:18.052097+00	\N
101	LCK-REG-261122-000381	36315	seed-proof-LCK-REG-261122-000381-36315-4b76.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	29	2026-11-25 00:12:18.154679+00	2026-11-25 00:12:18.154679+00	\N
102	LCK-REG-261122-000373	36282	seed-proof-LCK-REG-261122-000373-36282-670a.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:18.253496+00	2026-11-25 00:12:18.253496+00	\N
103	LCK-SDY-261122-000365	36248	seed-proof-LCK-SDY-261122-000365-36248-c92f.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:18.391845+00	2026-11-25 00:12:18.391845+00	\N
104	LCK-REG-261122-000381	36314	seed-proof-LCK-REG-261122-000381-36314-4fdb.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:18.646634+00	2026-11-25 00:12:18.646634+00	\N
105	LCK-REG-261122-000373	36281	seed-proof-LCK-REG-261122-000373-36281-b5eb.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	3	2026-11-25 00:12:18.72123+00	2026-11-25 00:12:18.721231+00	\N
106	LCK-SDY-261122-000365	36247	seed-proof-LCK-SDY-261122-000365-36247-6e0e.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:18.853039+00	2026-11-25 00:12:18.853039+00	\N
107	LCK-REG-261122-000381	36313	seed-proof-LCK-REG-261122-000381-36313-c9ee.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:19.049435+00	2026-11-25 00:12:19.049435+00	\N
108	LCK-REG-261122-000373	36280	seed-proof-LCK-REG-261122-000373-36280-47b1.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:19.196472+00	2026-11-25 00:12:19.196472+00	\N
109	LCK-SDY-261122-000365	36246	seed-proof-LCK-SDY-261122-000365-36246-504a.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	27	2026-11-25 00:12:19.290204+00	2026-11-25 00:12:19.290204+00	\N
110	LCK-REG-261122-000373	36279	seed-proof-LCK-REG-261122-000373-36279-0178.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:19.451485+00	2026-11-25 00:12:19.451485+00	\N
111	LCK-SDY-261122-000365	36245	seed-proof-LCK-SDY-261122-000365-36245-e0d9.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:19.555232+00	2026-11-25 00:12:19.555232+00	\N
112	LCK-SDY-261122-000365	36244	seed-proof-LCK-SDY-261122-000365-36244-1946.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:19.652723+00	2026-11-25 00:12:19.652723+00	\N
113	LCK-EXP-261121-000358	36129	seed-proof-LCK-EXP-261121-000358-36129-f403.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	24	2026-11-25 00:12:19.794647+00	2026-11-25 00:12:19.794647+00	\N
114	LCK-EXP-261121-000358	36128	seed-proof-LCK-EXP-261121-000358-36128-dffd.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:19.949202+00	2026-11-25 00:12:19.949202+00	\N
115	LCK-EXP-261121-000358	36127	seed-proof-LCK-EXP-261121-000358-36127-ed6c.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:20.020535+00	2026-11-25 00:12:20.020536+00	\N
116	LCK-REG-261121-000333	36287	seed-proof-LCK-REG-261121-000333-36287-b677.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:20.096644+00	2026-11-25 00:12:20.096644+00	\N
117	LCK-REG-261121-000325	36253	seed-proof-LCK-REG-261121-000325-36253-d669.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:20.174686+00	2026-11-25 00:12:20.174686+00	\N
118	LCK-KRG-261121-000341	36319	seed-proof-LCK-KRG-261121-000341-36319-7e4d.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	30	2026-11-25 00:12:20.375232+00	2026-11-25 00:12:20.375232+00	\N
119	LCK-SDY-261121-000317	36218	seed-proof-LCK-SDY-261121-000317-36218-17c4.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:20.452732+00	2026-11-25 00:12:20.452732+00	\N
120	LCK-REG-261121-000333	36286	seed-proof-LCK-REG-261121-000333-36286-f343.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:20.528511+00	2026-11-25 00:12:20.528511+00	\N
121	LCK-REG-261121-000325	36252	seed-proof-LCK-REG-261121-000325-36252-8abc.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:20.599894+00	2026-11-25 00:12:20.599894+00	\N
122	LCK-KRG-261121-000341	36318	seed-proof-LCK-KRG-261121-000341-36318-8059.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:20.680217+00	2026-11-25 00:12:20.680217+00	\N
123	LCK-SDY-261121-000317	36217	seed-proof-LCK-SDY-261121-000317-36217-a9b1.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:20.889891+00	2026-11-25 00:12:20.889891+00	\N
124	LCK-REG-261121-000333	36285	seed-proof-LCK-REG-261121-000333-36285-c772.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:20.990093+00	2026-11-25 00:12:20.990093+00	\N
125	LCK-REG-261121-000325	36251	seed-proof-LCK-REG-261121-000325-36251-a6cb.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	28	2026-11-25 00:12:21.176621+00	2026-11-25 00:12:21.176621+00	\N
126	LCK-KRG-261121-000341	36317	seed-proof-LCK-KRG-261121-000341-36317-21e5.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:21.253072+00	2026-11-25 00:12:21.253072+00	\N
127	LCK-SDY-261121-000317	36216	seed-proof-LCK-SDY-261121-000317-36216-055e.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	2	2026-11-25 00:12:21.348464+00	2026-11-25 00:12:21.348464+00	\N
128	LCK-REG-261121-000333	36284	seed-proof-LCK-REG-261121-000333-36284-6a72.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:21.551243+00	2026-11-25 00:12:21.551243+00	\N
129	LCK-REG-261121-000325	36250	seed-proof-LCK-REG-261121-000325-36250-04cf.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:21.650273+00	2026-11-25 00:12:21.650273+00	\N
130	LCK-SDY-261121-000317	36215	seed-proof-LCK-SDY-261121-000317-36215-2924.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:21.789253+00	2026-11-25 00:12:21.789253+00	\N
131	LCK-REG-261121-000325	36249	seed-proof-LCK-REG-261121-000325-36249-6dff.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:21.9917+00	2026-11-25 00:12:21.991701+00	\N
132	LCK-SDY-261121-000317	36214	seed-proof-LCK-SDY-261121-000317-36214-5112.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:22.157663+00	2026-11-25 00:12:22.157663+00	\N
133	LCK-REG-261121-000309	36187	seed-proof-LCK-REG-261121-000309-36187-ac8b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:22.296457+00	2026-11-25 00:12:22.296457+00	\N
134	LCK-KRG-261121-000291	36159	seed-proof-LCK-KRG-261121-000291-36159-1eb4.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:22.449783+00	2026-11-25 00:12:22.449784+00	\N
135	LCK-KRG-261121-000291	36158	seed-proof-LCK-KRG-261121-000291-36158-8a4b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:22.795835+00	2026-11-25 00:12:22.795835+00	\N
136	LCK-REG-261120-000284	36324	seed-proof-LCK-REG-261120-000284-36324-1d40.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	36	2026-11-25 00:12:23.101059+00	2026-11-25 00:12:23.101059+00	\N
137	LCK-EXP-261120-000276	36292	seed-proof-LCK-EXP-261120-000276-36292-ba4c.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	35	2026-11-25 00:12:23.251222+00	2026-11-25 00:12:23.251222+00	\N
138	LCK-REG-261120-000284	36323	seed-proof-LCK-REG-261120-000284-36323-2242.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	36	2026-11-25 00:12:23.350765+00	2026-11-25 00:12:23.350765+00	\N
139	LCK-EXP-261120-000276	36291	seed-proof-LCK-EXP-261120-000276-36291-820b.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	35	2026-11-25 00:12:23.689178+00	2026-11-25 00:12:23.689178+00	\N
140	LCK-REG-261120-000268	36258	seed-proof-LCK-REG-261120-000268-36258-9cfd.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	34	2026-11-25 00:12:23.795553+00	2026-11-25 00:12:23.795553+00	\N
141	LCK-REG-261120-000284	36322	seed-proof-LCK-REG-261120-000284-36322-456f.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	31	2026-11-25 00:12:23.952564+00	2026-11-25 00:12:23.952564+00	\N
142	LCK-EXP-261120-000276	36290	seed-proof-LCK-EXP-261120-000276-36290-1fe2.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	24	2026-11-25 00:12:24.053387+00	2026-11-25 00:12:24.053387+00	\N
143	LCK-REG-261120-000268	36257	seed-proof-LCK-REG-261120-000268-36257-5f01.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:24.29063+00	2026-11-25 00:12:24.29063+00	\N
144	LCK-KRG-261120-000250	36223	seed-proof-LCK-KRG-261120-000250-36223-6401.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	39	2026-11-25 00:12:24.591896+00	2026-11-25 00:12:24.591896+00	\N
145	LCK-REG-261120-000284	36321	seed-proof-LCK-REG-261120-000284-36321-b3e0.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:24.797771+00	2026-11-25 00:12:24.797771+00	\N
146	LCK-SDY-261120-000243	36192	seed-proof-LCK-SDY-261120-000243-36192-62e1.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:25.091061+00	2026-11-25 00:12:25.091061+00	\N
147	LCK-EXP-261120-000276	36289	seed-proof-LCK-EXP-261120-000276-36289-507e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:25.398923+00	2026-11-25 00:12:25.398923+00	\N
148	LCK-REG-261120-000268	36256	seed-proof-LCK-REG-261120-000268-36256-2ac0.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	29	2026-11-25 00:12:25.554026+00	2026-11-25 00:12:25.554027+00	\N
149	LCK-REG-261120-000284	36320	seed-proof-LCK-REG-261120-000284-36320-cfd6.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:25.694243+00	2026-11-25 00:12:25.694243+00	\N
150	LCK-KRG-261120-000250	36222	seed-proof-LCK-KRG-261120-000250-36222-817a.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	39	2026-11-25 00:12:26.089966+00	2026-11-25 00:12:26.089966+00	\N
151	LCK-EXP-261120-000276	36288	seed-proof-LCK-EXP-261120-000276-36288-14ab.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:26.245369+00	2026-11-25 00:12:26.245369+00	\N
152	LCK-SDY-261120-000243	36191	seed-proof-LCK-SDY-261120-000243-36191-d20f.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:26.589857+00	2026-11-25 00:12:26.589857+00	\N
153	LCK-REG-261120-000235	36164	seed-proof-LCK-REG-261120-000235-36164-d31e.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	41	2026-11-25 00:12:26.890126+00	2026-11-25 00:12:26.890126+00	\N
154	LCK-REG-261120-000268	36255	seed-proof-LCK-REG-261120-000268-36255-46e4.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:27.057588+00	2026-11-25 00:12:27.057588+00	\N
155	LCK-KRG-261120-000250	36221	seed-proof-LCK-KRG-261120-000250-36221-91dd.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	3	2026-11-25 00:12:27.160542+00	2026-11-25 00:12:27.160542+00	\N
156	LCK-REG-261120-000227	36134	seed-proof-LCK-REG-261120-000227-36134-2585.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	36	2026-11-25 00:12:27.297203+00	2026-11-25 00:12:27.297203+00	\N
157	LCK-SDY-261120-000243	36190	seed-proof-LCK-SDY-261120-000243-36190-b9f8.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	27	2026-11-25 00:12:27.394713+00	2026-11-25 00:12:27.394713+00	\N
158	LCK-REG-261120-000268	36254	seed-proof-LCK-REG-261120-000268-36254-ab95.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:27.490583+00	2026-11-25 00:12:27.490583+00	\N
159	LCK-REG-261120-000235	36163	seed-proof-LCK-REG-261120-000235-36163-c6ed.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	41	2026-11-25 00:12:27.58993+00	2026-11-25 00:12:27.589931+00	\N
160	LCK-KRG-261120-000250	36220	seed-proof-LCK-KRG-261120-000250-36220-29a1.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:27.747621+00	2026-11-25 00:12:27.747621+00	\N
161	LCK-REG-261120-000227	36133	seed-proof-LCK-REG-261120-000227-36133-50a7.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	36	2026-11-25 00:12:27.832483+00	2026-11-25 00:12:27.832483+00	\N
162	LCK-SDY-261120-000243	36189	seed-proof-LCK-SDY-261120-000243-36189-610b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:27.939112+00	2026-11-25 00:12:27.939112+00	\N
163	LCK-REG-261120-000235	36162	seed-proof-LCK-REG-261120-000235-36162-8813.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	32	2026-11-25 00:12:28.0087+00	2026-11-25 00:12:28.0087+00	\N
164	LCK-KRG-261120-000250	36219	seed-proof-LCK-KRG-261120-000250-36219-ded8.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:28.148789+00	2026-11-25 00:12:28.148789+00	\N
165	LCK-REG-261120-000227	36132	seed-proof-LCK-REG-261120-000227-36132-8ad2.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	25	2026-11-25 00:12:28.243629+00	2026-11-25 00:12:28.243629+00	\N
166	LCK-SDY-261120-000243	36188	seed-proof-LCK-SDY-261120-000243-36188-0fbb.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:28.315254+00	2026-11-25 00:12:28.315254+00	\N
167	LCK-REG-261120-000235	36161	seed-proof-LCK-REG-261120-000235-36161-df93.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:28.460033+00	2026-11-25 00:12:28.460033+00	\N
168	LCK-REG-261120-000227	36131	seed-proof-LCK-REG-261120-000227-36131-540a.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:28.548326+00	2026-11-25 00:12:28.548326+00	\N
169	LCK-REG-261120-000235	36160	seed-proof-LCK-REG-261120-000235-36160-f0ab.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:28.695893+00	2026-11-25 00:12:28.695893+00	\N
170	LCK-REG-261120-000227	36130	seed-proof-LCK-REG-261120-000227-36130-a891.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:28.768063+00	2026-11-25 00:12:28.768063+00	\N
171	LCK-EXP-261119-000212	36263	seed-proof-LCK-EXP-261119-000212-36263-c105.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	35	2026-11-25 00:12:28.850359+00	2026-11-25 00:12:28.850359+00	\N
172	LCK-EXP-261119-000212	36262	seed-proof-LCK-EXP-261119-000212-36262-c13a.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	35	2026-11-25 00:12:28.990273+00	2026-11-25 00:12:28.990273+00	\N
173	LCK-REG-261119-000204	36228	seed-proof-LCK-REG-261119-000204-36228-4e28.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	34	2026-11-25 00:12:29.062771+00	2026-11-25 00:12:29.062771+00	\N
174	LCK-REG-261119-000196	36197	seed-proof-LCK-REG-261119-000196-36197-11cd.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:29.25401+00	2026-11-25 00:12:29.254011+00	\N
175	LCK-EXP-261119-000212	36261	seed-proof-LCK-EXP-261119-000212-36261-583f.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	30	2026-11-25 00:12:29.327338+00	2026-11-25 00:12:29.327338+00	\N
176	LCK-REG-261119-000204	36227	seed-proof-LCK-REG-261119-000204-36227-3d2a.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:29.445598+00	2026-11-25 00:12:29.445598+00	\N
177	LCK-REG-261119-000196	36196	seed-proof-LCK-REG-261119-000196-36196-4317.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:29.550285+00	2026-11-25 00:12:29.550286+00	\N
178	LCK-SDY-261119-000188	36169	seed-proof-LCK-SDY-261119-000188-36169-d7b0.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:29.69037+00	2026-11-25 00:12:29.69037+00	\N
179	LCK-EXP-261119-000212	36260	seed-proof-LCK-EXP-261119-000212-36260-9ac6.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:29.771845+00	2026-11-25 00:12:29.771845+00	\N
180	LCK-REG-261119-000204	36226	seed-proof-LCK-REG-261119-000204-36226-0448.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:29.953713+00	2026-11-25 00:12:29.953713+00	\N
181	LCK-REG-261119-000196	36195	seed-proof-LCK-REG-261119-000196-36195-0c4c.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	28	2026-11-25 00:12:30.057562+00	2026-11-25 00:12:30.057562+00	\N
182	LCK-EXP-261119-000212	36259	seed-proof-LCK-EXP-261119-000212-36259-1f0b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:30.197239+00	2026-11-25 00:12:30.197239+00	\N
183	LCK-SDY-261119-000188	36168	seed-proof-LCK-SDY-261119-000188-36168-3d34.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:30.318267+00	2026-11-25 00:12:30.318267+00	\N
184	LCK-KRG-261119-000170	36139	seed-proof-LCK-KRG-261119-000170-36139-f8b3.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	39	2026-11-25 00:12:30.394091+00	2026-11-25 00:12:30.394091+00	\N
185	LCK-REG-261119-000204	36225	seed-proof-LCK-REG-261119-000204-36225-3fc3.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:30.564315+00	2026-11-25 00:12:30.564315+00	\N
186	LCK-REG-261119-000196	36194	seed-proof-LCK-REG-261119-000196-36194-e85c.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:30.889114+00	2026-11-25 00:12:30.889114+00	\N
187	LCK-SDY-261119-000188	36167	seed-proof-LCK-SDY-261119-000188-36167-5249.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	2	2026-11-25 00:12:30.990379+00	2026-11-25 00:12:30.99038+00	\N
188	LCK-REG-261119-000204	36224	seed-proof-LCK-REG-261119-000204-36224-159a.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:31.073518+00	2026-11-25 00:12:31.073519+00	\N
189	LCK-KRG-261119-000170	36138	seed-proof-LCK-KRG-261119-000170-36138-97e5.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	39	2026-11-25 00:12:31.253773+00	2026-11-25 00:12:31.253773+00	\N
190	LCK-REG-261119-000196	36193	seed-proof-LCK-REG-261119-000196-36193-ae91.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:31.38943+00	2026-11-25 00:12:31.38943+00	\N
191	LCK-SDY-261119-000188	36166	seed-proof-LCK-SDY-261119-000188-36166-56e1.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:31.466408+00	2026-11-25 00:12:31.466408+00	\N
192	LCK-KRG-261119-000170	36137	seed-proof-LCK-KRG-261119-000170-36137-0905.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	26	2026-11-25 00:12:31.59593+00	2026-11-25 00:12:31.59593+00	\N
193	LCK-SDY-261119-000188	36165	seed-proof-LCK-SDY-261119-000188-36165-ff61.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:31.755721+00	2026-11-25 00:12:31.755721+00	\N
194	LCK-KRG-261119-000170	36136	seed-proof-LCK-KRG-261119-000170-36136-4ca3.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:31.858411+00	2026-11-25 00:12:31.858411+00	\N
195	LCK-REG-261119-000162	36329	seed-proof-LCK-REG-261119-000162-36329-4cd4.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	41	2026-11-25 00:12:31.992345+00	2026-11-25 00:12:31.992346+00	\N
196	LCK-KRG-261119-000170	36135	seed-proof-LCK-KRG-261119-000170-36135-2d1a.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:32.252674+00	2026-11-25 00:12:32.252674+00	\N
197	LCK-REG-261119-000162	36328	seed-proof-LCK-REG-261119-000162-36328-d7b7.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	41	2026-11-25 00:12:32.334554+00	2026-11-25 00:12:32.334554+00	\N
198	LCK-KRG-261119-000154	36297	seed-proof-LCK-KRG-261119-000154-36297-33bb.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	38	2026-11-25 00:12:32.460266+00	2026-11-25 00:12:32.460266+00	\N
199	LCK-REG-261119-000162	36327	seed-proof-LCK-REG-261119-000162-36327-009e.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	32	2026-11-25 00:12:32.668253+00	2026-11-25 00:12:32.668254+00	\N
200	LCK-KRG-261119-000154	36296	seed-proof-LCK-KRG-261119-000154-36296-36a9.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	38	2026-11-25 00:12:32.892432+00	2026-11-25 00:12:32.892432+00	\N
201	LCK-REG-261119-000162	36326	seed-proof-LCK-REG-261119-000162-36326-572f.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:33.170101+00	2026-11-25 00:12:33.170101+00	\N
202	LCK-KRG-261119-000154	36295	seed-proof-LCK-KRG-261119-000154-36295-b922.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	25	2026-11-25 00:12:33.510321+00	2026-11-25 00:12:33.510322+00	\N
203	LCK-REG-261119-000162	36325	seed-proof-LCK-REG-261119-000162-36325-fdbd.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:33.772783+00	2026-11-25 00:12:33.772783+00	\N
204	LCK-KRG-261119-000154	36294	seed-proof-LCK-KRG-261119-000154-36294-c9a7.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:34.148559+00	2026-11-25 00:12:34.148559+00	\N
205	LCK-KRG-261119-000154	36293	seed-proof-LCK-KRG-261119-000154-36293-9f60.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:34.393576+00	2026-11-25 00:12:34.393576+00	\N
206	LCK-REG-261118-000148	36174	seed-proof-LCK-REG-261118-000148-36174-94ee.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:34.655606+00	2026-11-25 00:12:34.655606+00	\N
207	LCK-REG-261118-000148	36173	seed-proof-LCK-REG-261118-000148-36173-ad7f.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:34.911204+00	2026-11-25 00:12:34.911204+00	\N
208	LCK-SDY-261118-000130	36144	seed-proof-LCK-SDY-261118-000130-36144-1af6.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:35.218725+00	2026-11-25 00:12:35.218725+00	\N
209	LCK-REG-261118-000148	36172	seed-proof-LCK-REG-261118-000148-36172-8b57.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	3	2026-11-25 00:12:35.374578+00	2026-11-25 00:12:35.374578+00	\N
210	LCK-SDY-261118-000130	36143	seed-proof-LCK-SDY-261118-000130-36143-5015.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:35.790315+00	2026-11-25 00:12:35.790315+00	\N
211	LCK-REG-261118-000148	36171	seed-proof-LCK-REG-261118-000148-36171-782b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:36.104031+00	2026-11-25 00:12:36.104031+00	\N
212	LCK-SDY-261118-000130	36142	seed-proof-LCK-SDY-261118-000130-36142-2213.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	27	2026-11-25 00:12:36.476181+00	2026-11-25 00:12:36.476181+00	\N
213	LCK-REG-261118-000148	36170	seed-proof-LCK-REG-261118-000148-36170-21a6.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:36.63935+00	2026-11-25 00:12:36.63935+00	\N
214	LCK-SDY-261118-000130	36141	seed-proof-LCK-SDY-261118-000130-36141-d68f.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:36.85455+00	2026-11-25 00:12:36.85455+00	\N
215	LCK-SDY-261118-000122	36334	seed-proof-LCK-SDY-261118-000122-36334-e46b.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:37.09125+00	2026-11-25 00:12:37.09125+00	\N
216	LCK-SDY-261118-000130	36140	seed-proof-LCK-SDY-261118-000130-36140-14af.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:37.344994+00	2026-11-25 00:12:37.344994+00	\N
217	LCK-SDY-261118-000122	36333	seed-proof-LCK-SDY-261118-000122-36333-7743.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:37.718588+00	2026-11-25 00:12:37.718588+00	\N
218	LCK-REG-261118-000114	36302	seed-proof-LCK-REG-261118-000114-36302-3502.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	37	2026-11-25 00:12:37.838018+00	2026-11-25 00:12:37.838018+00	\N
219	LCK-REG-261118-000106	36268	seed-proof-LCK-REG-261118-000106-36268-1dd7.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	36	2026-11-25 00:12:38.087582+00	2026-11-25 00:12:38.087582+00	\N
220	LCK-SDY-261118-000122	36332	seed-proof-LCK-SDY-261118-000122-36332-b5f7.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	2	2026-11-25 00:12:38.196074+00	2026-11-25 00:12:38.196074+00	\N
221	LCK-REG-261118-000114	36301	seed-proof-LCK-REG-261118-000114-36301-7099.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	37	2026-11-25 00:12:38.281609+00	2026-11-25 00:12:38.281609+00	\N
222	LCK-REG-261118-000106	36267	seed-proof-LCK-REG-261118-000106-36267-1233.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	36	2026-11-25 00:12:38.573747+00	2026-11-25 00:12:38.573747+00	\N
223	LCK-EXP-261118-000098	36233	seed-proof-LCK-EXP-261118-000098-36233-adf8.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	35	2026-11-25 00:12:38.811216+00	2026-11-25 00:12:38.811216+00	\N
224	LCK-SDY-261118-000122	36331	seed-proof-LCK-SDY-261118-000122-36331-2089.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:38.914987+00	2026-11-25 00:12:38.914987+00	\N
225	LCK-REG-261118-000114	36300	seed-proof-LCK-REG-261118-000114-36300-bb30.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	26	2026-11-25 00:12:39.291944+00	2026-11-25 00:12:39.291944+00	\N
226	LCK-REG-261118-000106	36266	seed-proof-LCK-REG-261118-000106-36266-d409.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	31	2026-11-25 00:12:39.493435+00	2026-11-25 00:12:39.493436+00	\N
227	LCK-SDY-261118-000122	36330	seed-proof-LCK-SDY-261118-000122-36330-7e7a.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	2	2026-11-25 00:12:39.830272+00	2026-11-25 00:12:39.830272+00	\N
228	LCK-EXP-261118-000098	36232	seed-proof-LCK-EXP-261118-000098-36232-7bfc.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	35	2026-11-25 00:12:40.277118+00	2026-11-25 00:12:40.277119+00	\N
229	LCK-KRG-261118-000080	36202	seed-proof-LCK-KRG-261118-000080-36202-1bc1.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	38	2026-11-25 00:12:40.593918+00	2026-11-25 00:12:40.593918+00	\N
230	LCK-REG-261118-000114	36299	seed-proof-LCK-REG-261118-000114-36299-902e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:41.071181+00	2026-11-25 00:12:41.071182+00	\N
231	LCK-REG-261118-000106	36265	seed-proof-LCK-REG-261118-000106-36265-d86b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:41.379205+00	2026-11-25 00:12:41.379205+00	\N
232	LCK-EXP-261118-000098	36231	seed-proof-LCK-EXP-261118-000098-36231-f30f.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	24	2026-11-25 00:12:41.797536+00	2026-11-25 00:12:41.797536+00	\N
233	LCK-REG-261118-000114	36298	seed-proof-LCK-REG-261118-000114-36298-3d54.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	26	2026-11-25 00:12:42.151467+00	2026-11-25 00:12:42.151467+00	\N
234	LCK-KRG-261118-000080	36201	seed-proof-LCK-KRG-261118-000080-36201-9c23.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	38	2026-11-25 00:12:42.315285+00	2026-11-25 00:12:42.315285+00	\N
235	LCK-REG-261118-000106	36264	seed-proof-LCK-REG-261118-000106-36264-fa45.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	31	2026-11-25 00:12:42.491183+00	2026-11-25 00:12:42.491183+00	\N
236	LCK-EXP-261118-000098	36230	seed-proof-LCK-EXP-261118-000098-36230-f0a9.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:42.717032+00	2026-11-25 00:12:42.717032+00	\N
237	LCK-KRG-261118-000080	36200	seed-proof-LCK-KRG-261118-000080-36200-243d.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	29	2026-11-25 00:12:42.990822+00	2026-11-25 00:12:42.990822+00	\N
238	LCK-EXP-261118-000098	36229	seed-proof-LCK-EXP-261118-000098-36229-4bda.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	24	2026-11-25 00:12:43.203833+00	2026-11-25 00:12:43.203833+00	\N
239	LCK-KRG-261118-000080	36199	seed-proof-LCK-KRG-261118-000080-36199-f8da.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:43.497107+00	2026-11-25 00:12:43.497107+00	\N
240	LCK-KRG-261118-000080	36198	seed-proof-LCK-KRG-261118-000080-36198-a3a6.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	29	2026-11-25 00:12:43.759994+00	2026-11-25 00:12:43.759994+00	\N
241	LCK-REG-261117-000073	36339	seed-proof-LCK-REG-261117-000073-36339-d232.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:43.926019+00	2026-11-25 00:12:43.926019+00	\N
242	LCK-REG-261117-000073	36338	seed-proof-LCK-REG-261117-000073-36338-aad5.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:44.104983+00	2026-11-25 00:12:44.104983+00	\N
243	LCK-SDY-261117-000065	36307	seed-proof-LCK-SDY-261117-000065-36307-ff70.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	5	2026-11-25 00:12:44.392026+00	2026-11-25 00:12:44.392026+00	\N
244	LCK-REG-261117-000073	36337	seed-proof-LCK-REG-261117-000073-36337-4496.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	3	2026-11-25 00:12:44.656802+00	2026-11-25 00:12:44.656802+00	\N
245	LCK-SDY-261117-000065	36306	seed-proof-LCK-SDY-261117-000065-36306-0e72.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	5	2026-11-25 00:12:44.890371+00	2026-11-25 00:12:44.890372+00	\N
246	LCK-KRG-261117-000057	36273	seed-proof-LCK-KRG-261117-000057-36273-b46c.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	41	2026-11-25 00:12:45.199204+00	2026-11-25 00:12:45.199204+00	\N
247	LCK-REG-261117-000040	36238	seed-proof-LCK-REG-261117-000040-36238-76e6.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	36	2026-11-25 00:12:45.352862+00	2026-11-25 00:12:45.352862+00	\N
248	LCK-REG-261117-000073	36336	seed-proof-LCK-REG-261117-000073-36336-691c.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:45.625005+00	2026-11-25 00:12:45.625006+00	\N
249	LCK-SDY-261117-000065	36305	seed-proof-LCK-SDY-261117-000065-36305-7996.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	27	2026-11-25 00:12:45.889877+00	2026-11-25 00:12:45.889877+00	\N
250	LCK-KRG-261117-000057	36272	seed-proof-LCK-KRG-261117-000057-36272-95b6.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	41	2026-11-25 00:12:46.091287+00	2026-11-25 00:12:46.091287+00	\N
251	LCK-REG-261117-000073	36335	seed-proof-LCK-REG-261117-000073-36335-bd03.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	3	2026-11-25 00:12:46.386121+00	2026-11-25 00:12:46.386121+00	\N
252	LCK-REG-261117-000040	36237	seed-proof-LCK-REG-261117-000040-36237-3137.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	36	2026-11-25 00:12:46.548218+00	2026-11-25 00:12:46.548218+00	\N
253	LCK-EXP-261117-000032	36207	seed-proof-LCK-EXP-261117-000032-36207-54ae.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	35	2026-11-25 00:12:46.70022+00	2026-11-25 00:12:46.70022+00	\N
254	LCK-SDY-261117-000065	36304	seed-proof-LCK-SDY-261117-000065-36304-29da.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:46.910868+00	2026-11-25 00:12:46.910868+00	\N
255	LCK-KRG-261117-000057	36271	seed-proof-LCK-KRG-261117-000057-36271-4250.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	32	2026-11-25 00:12:47.067307+00	2026-11-25 00:12:47.067307+00	\N
256	LCK-REG-261117-000024	36179	seed-proof-LCK-REG-261117-000024-36179-f8fe.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	34	2026-11-25 00:12:47.457911+00	2026-11-25 00:12:47.457911+00	\N
257	LCK-REG-261117-000040	36236	seed-proof-LCK-REG-261117-000040-36236-e419.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	25	2026-11-25 00:12:47.610426+00	2026-11-25 00:12:47.610426+00	\N
258	LCK-SDY-261117-000065	36303	seed-proof-LCK-SDY-261117-000065-36303-5132.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	27	2026-11-25 00:12:47.787001+00	2026-11-25 00:12:47.787001+00	\N
259	LCK-EXP-261117-000032	36206	seed-proof-LCK-EXP-261117-000032-36206-cc80.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	35	2026-11-25 00:12:48.061949+00	2026-11-25 00:12:48.061949+00	\N
260	LCK-KRG-261117-000057	36270	seed-proof-LCK-KRG-261117-000057-36270-cabe.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:48.224261+00	2026-11-25 00:12:48.224261+00	\N
261	LCK-REG-261117-000024	36178	seed-proof-LCK-REG-261117-000024-36178-167e.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	34	2026-11-25 00:12:48.582602+00	2026-11-25 00:12:48.582602+00	\N
262	LCK-REG-261117-000016	36149	seed-proof-LCK-REG-261117-000016-36149-0952.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	33	2026-11-25 00:12:48.791174+00	2026-11-25 00:12:48.791174+00	\N
263	LCK-REG-261117-000040	36235	seed-proof-LCK-REG-261117-000040-36235-440c.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:49.012486+00	2026-11-25 00:12:49.012486+00	\N
264	LCK-EXP-261117-000032	36205	seed-proof-LCK-EXP-261117-000032-36205-b523.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	30	2026-11-25 00:12:49.090713+00	2026-11-25 00:12:49.090713+00	\N
265	LCK-KRG-261117-000057	36269	seed-proof-LCK-KRG-261117-000057-36269-e374.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	32	2026-11-25 00:12:49.287209+00	2026-11-25 00:12:49.287209+00	\N
266	LCK-REG-261117-000024	36177	seed-proof-LCK-REG-261117-000024-36177-53bd.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:49.398397+00	2026-11-25 00:12:49.398397+00	\N
267	LCK-REG-261117-000040	36234	seed-proof-LCK-REG-261117-000040-36234-ff15.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	25	2026-11-25 00:12:49.60556+00	2026-11-25 00:12:49.60556+00	\N
268	LCK-REG-261117-000016	36148	seed-proof-LCK-REG-261117-000016-36148-8003.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	33	2026-11-25 00:12:49.868054+00	2026-11-25 00:12:49.868054+00	\N
269	LCK-EXP-261117-000032	36204	seed-proof-LCK-EXP-261117-000032-36204-baf9.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:50.031316+00	2026-11-25 00:12:50.031316+00	\N
270	LCK-REG-261117-000024	36176	seed-proof-LCK-REG-261117-000024-36176-4972.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:50.18981+00	2026-11-25 00:12:50.18981+00	\N
271	LCK-REG-261117-000016	36147	seed-proof-LCK-REG-261117-000016-36147-ecc6.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	28	2026-11-25 00:12:50.450466+00	2026-11-25 00:12:50.450466+00	\N
272	LCK-EXP-261117-000032	36203	seed-proof-LCK-EXP-261117-000032-36203-91dd.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	30	2026-11-25 00:12:50.623367+00	2026-11-25 00:12:50.623367+00	\N
273	LCK-REG-261117-000024	36175	seed-proof-LCK-REG-261117-000024-36175-8a2a.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:50.791301+00	2026-11-25 00:12:50.791301+00	\N
274	LCK-REG-261117-000016	36146	seed-proof-LCK-REG-261117-000016-36146-b8a9.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:51.071261+00	2026-11-25 00:12:51.071261+00	\N
275	LCK-REG-261117-000016	36145	seed-proof-LCK-REG-261117-000016-36145-d887.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	28	2026-11-25 00:12:51.197165+00	2026-11-25 00:12:51.197165+00	\N
276	LCK-REG-261123-000695	36051	seed-proof-LCK-REG-261123-000695-36051-59e8.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:51.390568+00	2026-11-25 00:12:51.390568+00	\N
277	LCK-REG-261123-000679	36050	seed-proof-LCK-REG-261123-000679-36050-b114.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:51.667399+00	2026-11-25 00:12:51.6674+00	\N
278	LCK-REG-261123-000539	36015	seed-proof-LCK-REG-261123-000539-36015-025f.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:51.840498+00	2026-11-25 00:12:51.840498+00	\N
279	LCK-EXP-261123-000661	36047	seed-proof-LCK-EXP-261123-000661-36047-2ed9.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:51.959433+00	2026-11-25 00:12:51.959433+00	\N
280	LCK-KRG-261123-000505	36010	seed-proof-LCK-KRG-261123-000505-36010-7388.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:52.190265+00	2026-11-25 00:12:52.190265+00	\N
281	LCK-SDY-261123-000489	36003	seed-proof-LCK-SDY-261123-000489-36003-9ee5.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:52.516471+00	2026-11-25 00:12:52.516472+00	\N
282	LCK-SDY-261123-000562	36023	seed-proof-LCK-SDY-261123-000562-36023-ed78.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:52.675493+00	2026-11-25 00:12:52.675493+00	\N
283	LCK-KRG-261123-000604	36031	seed-proof-LCK-KRG-261123-000604-36031-86bf.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:53.079046+00	2026-11-25 00:12:53.079046+00	\N
284	LCK-KRG-261123-000455	35997	seed-proof-LCK-KRG-261123-000455-35997-2653.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:53.374973+00	2026-11-25 00:12:53.374973+00	\N
285	LCK-REG-261123-000612	36034	seed-proof-LCK-REG-261123-000612-36034-8788.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:53.539515+00	2026-11-25 00:12:53.539516+00	\N
286	LCK-EXP-261123-000463	36000	seed-proof-LCK-EXP-261123-000463-36000-e332.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:53.657489+00	2026-11-25 00:12:53.657489+00	\N
287	LCK-REG-261123-000513	36012	seed-proof-LCK-REG-261123-000513-36012-6450.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:53.824247+00	2026-11-25 00:12:53.824247+00	\N
288	LCK-REG-261123-000596	36030	seed-proof-LCK-REG-261123-000596-36030-cb5c.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:53.973534+00	2026-11-25 00:12:53.973534+00	\N
289	LCK-KRG-261123-000554	36020	seed-proof-LCK-KRG-261123-000554-36020-25c8.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:54.090596+00	2026-11-25 00:12:54.090596+00	\N
290	LCK-SDY-261123-000448	35993	seed-proof-LCK-SDY-261123-000448-35993-7789.jpg	9eca707b955f3595df49b92415c1ea0765b968fa55fbb0a61fe728c644d3e5bd	image/jpeg	787442	4	2026-11-25 00:12:54.298949+00	2026-11-25 00:12:54.298949+00	\N
291	LCK-SDY-261123-000687	36049	seed-proof-LCK-SDY-261123-000687-36049-bbc7.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:54.458674+00	2026-11-25 00:12:54.458674+00	\N
292	LCK-REG-261123-000570	36025	seed-proof-LCK-REG-261123-000570-36025-0431.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:54.574399+00	2026-11-25 00:12:54.574399+00	\N
293	LCK-REG-261123-000471	36002	seed-proof-LCK-REG-261123-000471-36002-47fa.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:54.691057+00	2026-11-25 00:12:54.691057+00	\N
294	DR-RESI-003	32990	seed-proof-DR-RESI-003-32990-b2b5.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:54.897907+00	2026-11-25 00:12:54.897907+00	\N
295	DR-RESI-002	32989	seed-proof-DR-RESI-002-32989-3fb1.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:55.010585+00	2026-11-25 00:12:55.010585+00	\N
296	DR-RESI-001	32988	seed-proof-DR-RESI-001-32988-2440.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:55.190677+00	2026-11-25 00:12:55.190677+00	\N
297	LCK-EXP-261123-000661	36046	seed-proof-LCK-EXP-261123-000661-36046-0c1b.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:55.474603+00	2026-11-25 00:12:55.474603+00	\N
298	LCK-REG-261123-000638	36039	seed-proof-LCK-REG-261123-000638-36039-5f2b.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:55.688035+00	2026-11-25 00:12:55.688035+00	\N
299	LCK-REG-261123-000612	36033	seed-proof-LCK-REG-261123-000612-36033-ce2e.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:55.841469+00	2026-11-25 00:12:55.841469+00	\N
300	LCK-SDY-261123-000562	36022	seed-proof-LCK-SDY-261123-000562-36022-376d.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:55.958463+00	2026-11-25 00:12:55.958463+00	\N
301	LCK-SDY-261123-000448	35992	seed-proof-LCK-SDY-261123-000448-35992-e1b4.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:56.252495+00	2026-11-25 00:12:56.252495+00	\N
302	LCK-KRG-261123-000455	35996	seed-proof-LCK-KRG-261123-000455-35996-e5e7.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:56.40837+00	2026-11-25 00:12:56.40837+00	\N
303	LCK-REG-261123-000596	36029	seed-proof-LCK-REG-261123-000596-36029-9c5e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:56.590736+00	2026-11-25 00:12:56.590736+00	\N
304	LCK-KRG-261123-000505	36009	seed-proof-LCK-KRG-261123-000505-36009-7b28.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:56.864324+00	2026-11-25 00:12:56.864325+00	\N
305	LCK-KRG-261123-000554	36019	seed-proof-LCK-KRG-261123-000554-36019-1a26.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:57.270309+00	2026-11-25 00:12:57.270309+00	\N
306	LCK-REG-261123-000570	36024	seed-proof-LCK-REG-261123-000570-36024-725e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:57.417439+00	2026-11-25 00:12:57.417439+00	\N
307	LCK-REG-261123-000638	36038	seed-proof-LCK-REG-261123-000638-36038-b839.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:57.577045+00	2026-11-25 00:12:57.577045+00	\N
308	LCK-REG-261123-000513	36011	seed-proof-LCK-REG-261123-000513-36011-4621.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:57.791477+00	2026-11-25 00:12:57.791477+00	\N
309	LCK-SDY-261123-000687	36048	seed-proof-LCK-SDY-261123-000687-36048-435a.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:57.983615+00	2026-11-25 00:12:57.983615+00	\N
310	LCK-EXP-261123-000463	35999	seed-proof-LCK-EXP-261123-000463-35999-0784.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:58.138966+00	2026-11-25 00:12:58.138966+00	\N
311	LCK-SDY-261123-000562	36021	seed-proof-LCK-SDY-261123-000562-36021-be86.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:58.38658+00	2026-11-25 00:12:58.38658+00	\N
312	LCK-SDY-261123-000448	35991	seed-proof-LCK-SDY-261123-000448-35991-b39f.jpg	4306911519785f83e9ebb26bfbd48010cc4e453db0e068a1d10fd5847dbc38c3	image/jpeg	814916	4	2026-11-25 00:12:58.621394+00	2026-11-25 00:12:58.621395+00	\N
313	LCK-REG-261123-000612	36032	seed-proof-LCK-REG-261123-000612-36032-cf17.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:58.778632+00	2026-11-25 00:12:58.778632+00	\N
314	LCK-KRG-261123-000455	35995	seed-proof-LCK-KRG-261123-000455-35995-1122.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:59.0082+00	2026-11-25 00:12:59.0082+00	\N
315	LCK-EXP-261123-000661	36045	seed-proof-LCK-EXP-261123-000661-36045-d207.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:59.129388+00	2026-11-25 00:12:59.129388+00	\N
316	LCK-EXP-261123-000463	35998	seed-proof-LCK-EXP-261123-000463-35998-d071.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:59.307259+00	2026-11-25 00:12:59.307259+00	\N
317	LCK-REG-261123-000471	36001	seed-proof-LCK-REG-261123-000471-36001-0201.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:59.492871+00	2026-11-25 00:12:59.492871+00	\N
318	LCK-KRG-261123-000505	36008	seed-proof-LCK-KRG-261123-000505-36008-83b5.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:59.699282+00	2026-11-25 00:12:59.699282+00	\N
319	LCK-KRG-261123-000455	35994	seed-proof-LCK-KRG-261123-000455-35994-236e.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:12:59.997914+00	2026-11-25 00:12:59.997914+00	\N
320	LCK-SDY-261123-000448	35990	seed-proof-LCK-SDY-261123-000448-35990-0864.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:13:00.226254+00	2026-11-25 00:13:00.226255+00	\N
321	LCK-SDY-261123-000448	35989	seed-proof-LCK-SDY-261123-000448-35989-a73b.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	4	2026-11-25 00:13:00.494805+00	2026-11-25 00:13:00.494806+00	\N
322	LCK-EXP-261127-000022	36354	seed-proof-LCK-EXP-261127-000022-36354-fc65.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	1	2026-11-26 20:42:49.810991+00	2026-11-26 20:42:49.810991+00	\N
323	LCK-EXP-261127-000022	36353	seed-proof-LCK-EXP-261127-000022-36353-cfbb.jpg	5641f920c567127ec43bfec4bcc84c5e6d32dd8e428a8bcb76f9357754b2d417	image/jpeg	853800	1	2026-11-26 20:42:49.914853+00	2026-11-26 20:42:49.914853+00	\N
324	LCK-REG-261127-000014	36352	seed-proof-LCK-REG-261127-000014-36352-3179.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	33	2026-11-26 20:42:50.015047+00	2026-11-26 20:42:50.015047+00	\N
325	LCK-REG-261127-000014	36351	seed-proof-LCK-REG-261127-000014-36351-a68b.jpg	b3699c2f821dfaa00e1a75ff8b492bcc887b6e837a10ea37da4f8b485d5415e5	image/jpeg	660213	1	2026-11-26 20:42:50.205813+00	2026-11-26 20:42:50.205813+00	\N
\.


ALTER TABLE public.proofs ENABLE TRIGGER ALL;

--
-- Data for Name: resi_counters; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.resi_counters DISABLE TRIGGER ALL;

COPY public.resi_counters (hub_code, resi_date, last_seq) FROM stdin;
GLOBAL	2026-11-23	2
GLOBAL	2026-11-24	3
GLOBAL	2026-11-27	2
GLOBAL	2026-12-07	1
GLOBAL	2026-12-10	1
\.


ALTER TABLE public.resi_counters ENABLE TRIGGER ALL;

--
-- Data for Name: shipment_assignments; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.shipment_assignments DISABLE TRIGGER ALL;

COPY public.shipment_assignments (id, shipment_code, courier_id, hub_id, assigned_by, assigned_at, unassigned_at, is_active) FROM stdin;
46	DR-RESI-003	35	14	4	2026-11-23 03:24:54.48503+00	\N	t
23	LCK-EXP-261118-000098	35	17	24	2026-11-18 05:22:00+00	\N	t
15	LCK-SDY-261120-000243	5	8	27	2026-11-20 08:33:00+00	\N	t
34	LCK-REG-261121-000333	34	32	4	2026-11-21 08:33:00+00	\N	t
40	LCK-REG-261122-000381	34	32	29	2026-11-22 06:44:00+00	\N	t
4	LCK-REG-261122-000399	34	20	4	2026-11-22 10:22:00+00	\N	t
8	LCK-REG-261117-000016	33	27	28	2026-11-17 05:22:00+00	2026-11-26 20:42:48.868179+00	f
13	LCK-REG-261117-000024	34	32	4	2026-11-17 06:44:00+00	2026-11-26 20:42:48.868675+00	f
18	LCK-EXP-261117-000032	35	6	30	2026-11-17 07:11:00+00	2026-11-26 20:42:48.868686+00	f
24	LCK-REG-261117-000040	36	13	25	2026-11-17 08:33:00+00	2026-11-26 20:42:48.868691+00	f
31	LCK-KRG-261117-000057	41	3	32	2026-11-17 09:00:00+00	2026-11-26 20:42:48.868694+00	f
38	LCK-SDY-261117-000065	5	8	27	2026-11-17 10:22:00+00	2026-11-26 20:42:48.868697+00	f
44	LCK-REG-261117-000073	33	19	3	2026-11-17 11:44:00+00	2026-11-26 20:42:48.8687+00	f
17	LCK-KRG-261118-000080	38	3	29	2026-11-18 04:00:00+00	2026-11-26 20:42:48.868725+00	f
30	LCK-REG-261118-000106	36	19	31	2026-11-18 06:44:00+00	2026-11-26 20:42:48.86873+00	f
37	LCK-REG-261118-000114	37	25	26	2026-11-18 07:11:00+00	2026-11-26 20:42:48.868733+00	f
43	LCK-SDY-261118-000122	5	14	2	2026-11-18 08:33:00+00	2026-11-26 20:42:48.868736+00	f
7	LCK-SDY-261118-000130	5	8	27	2026-11-18 12:11:00+00	2026-11-26 20:42:48.86874+00	f
12	LCK-REG-261118-000148	33	13	3	2026-11-18 13:33:00+00	2026-11-26 20:42:48.868744+00	f
36	LCK-KRG-261119-000154	38	11	25	2026-11-19 04:00:00+00	2026-11-26 20:42:48.868748+00	f
42	LCK-REG-261119-000162	41	20	32	2026-11-19 05:22:00+00	2026-11-26 20:42:48.868753+00	f
6	LCK-KRG-261119-000170	39	3	26	2026-11-19 09:00:00+00	2026-11-26 20:42:48.868757+00	f
11	LCK-SDY-261119-000188	5	14	2	2026-11-19 10:22:00+00	2026-11-26 20:42:48.868762+00	f
16	LCK-REG-261119-000196	33	19	28	2026-11-19 11:44:00+00	2026-11-26 20:42:48.868767+00	f
22	LCK-REG-261119-000204	34	25	4	2026-11-19 12:11:00+00	2026-11-26 20:42:48.868779+00	f
29	LCK-EXP-261119-000212	35	14	30	2026-11-19 13:33:00+00	2026-11-26 20:42:48.868783+00	f
5	LCK-REG-261120-000227	36	19	25	2026-11-20 06:44:00+00	2026-11-26 20:42:48.868787+00	f
10	LCK-REG-261120-000235	41	25	32	2026-11-20 07:11:00+00	2026-11-26 20:42:48.868792+00	f
21	LCK-KRG-261120-000250	39	11	3	2026-11-20 09:00:00+00	2026-11-26 20:42:48.868797+00	f
28	LCK-REG-261120-000268	34	20	29	2026-11-20 10:22:00+00	2026-11-26 20:42:48.868806+00	f
35	LCK-EXP-261120-000276	35	19	24	2026-11-20 11:44:00+00	2026-11-26 20:42:48.868809+00	f
41	LCK-REG-261120-000284	36	8	31	2026-11-20 12:11:00+00	2026-11-26 20:42:48.868812+00	f
20	LCK-SDY-261121-000317	5	14	2	2026-11-21 06:44:00+00	2026-11-26 20:42:48.868815+00	f
27	LCK-REG-261121-000325	33	8	28	2026-11-21 07:11:00+00	2026-11-26 20:42:48.86886+00	f
26	LCK-SDY-261122-000365	5	8	27	2026-11-22 04:00:00+00	2026-11-26 20:42:48.868868+00	f
33	LCK-REG-261122-000373	33	27	3	2026-11-22 05:22:00+00	2026-11-26 20:42:48.868872+00	f
45	LCK-KRG-261123-000430	40	3	4	2026-11-23 04:00:00+00	2026-11-26 20:42:48.868876+00	f
48	LCK-KRG-261123-000455	39	32	4	2026-11-23 03:24:54.485032+00	\N	t
50	LCK-KRG-261123-000505	40	20	4	2026-11-23 03:24:54.485036+00	\N	t
52	LCK-SDY-261123-000562	36	8	4	2026-11-23 03:24:54.485046+00	\N	t
54	LCK-REG-261123-000612	35	8	4	2026-11-23 03:24:54.48505+00	\N	t
57	LCK-EXP-261123-000661	34	6	4	2026-11-23 03:24:54.485054+00	\N	t
59	LCK-REG-261122-000423	33	27	2	2026-11-24 06:53:01.092328+00	2026-11-24 06:53:14.622541+00	f
63	LCK-SDY-261124-000025	40	32	2	2026-11-24 07:04:06.078658+00	\N	t
58	LCK-KRG-261124-000017	38	32	2	2026-11-24 06:48:12.736039+00	2026-11-24 07:22:17.367926+00	f
64	LCK-REG-261124-000033	38	32	\N	2026-11-24 07:46:14.672683+00	\N	t
65	LCK-REG-261127-000014	33	32	\N	2026-11-26 19:22:01.656385+00	\N	t
47	LCK-SDY-261123-000448	36	8	4	2026-11-23 03:24:54.485031+00	2026-11-26 20:42:48.868881+00	f
49	LCK-REG-261123-000497	35	32	4	2026-11-23 03:24:54.485036+00	2026-11-26 20:42:48.868909+00	f
51	LCK-EXP-261123-000547	34	32	4	2026-11-23 03:24:54.485039+00	2026-11-26 20:42:48.868915+00	f
53	LCK-EXP-261123-000588	5	19	4	2026-11-23 03:24:54.485047+00	2026-11-26 20:42:48.868919+00	f
55	LCK-EXP-261123-000620	36	20	4	2026-11-23 03:24:54.485051+00	2026-11-26 20:42:48.868922+00	f
56	LCK-KRG-261123-000653	39	32	4	2026-11-23 03:24:54.485053+00	2026-11-26 20:42:48.868925+00	f
2	LCK-REG-261123-000703	5	1	2	2026-11-23 12:17:31.261704+00	2026-11-26 20:42:48.868928+00	f
1	LCK-REG-261123-000711	5	1	2	2026-11-23 12:17:25.197506+00	2026-11-26 20:42:48.868931+00	f
3	LCK-REG-261123-000729	33	8	3	2026-11-23 07:11:00+00	2026-11-26 20:42:48.868934+00	f
9	LCK-REG-261123-000737	34	32	29	2026-11-23 08:33:00+00	2026-11-26 20:42:48.868936+00	f
14	LCK-KRG-261123-000745	41	3	24	2026-11-23 09:00:00+00	2026-11-26 20:42:48.868939+00	f
19	LCK-REG-261123-000752	36	27	31	2026-11-23 10:22:00+00	2026-11-26 20:42:48.868942+00	f
25	LCK-REG-261123-000760	37	32	26	2026-11-23 11:44:00+00	2026-11-26 20:42:48.868945+00	f
32	LCK-SDY-261123-000778	5	14	2	2026-11-23 12:11:00+00	2026-11-26 20:42:48.868947+00	f
39	LCK-REG-261123-000786	33	13	28	2026-11-23 13:33:00+00	2026-11-26 20:42:48.86895+00	f
60	LCK-REG-261122-000423	36	20	2	2026-11-24 06:53:14.624036+00	2026-11-26 20:42:48.868955+00	f
61	LCK-REG-261122-000415	39	8	2	2026-11-24 06:53:21.473359+00	2026-11-26 20:42:48.868958+00	f
62	LCK-EXP-261122-000407	36	20	2	2026-11-24 06:53:41.691431+00	2026-11-26 20:42:48.868963+00	f
66	LCK-EXP-261127-000022	33	32	\N	2026-11-26 19:38:25.162281+00	2026-11-26 20:42:48.868968+00	f
67	LCK-EXP-261127-000022	5	27	1	2026-12-07 05:14:50.754813+00	\N	t
68	LCK-REG-261210-000012	33	32	\N	2026-12-10 10:55:00.601744+00	\N	t
\.


ALTER TABLE public.shipment_assignments ENABLE TRIGGER ALL;

--
-- Data for Name: system_settings; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.system_settings DISABLE TRIGGER ALL;

COPY public.system_settings (key, enabled, label, description, updated_at) FROM stdin;
self_register	t	Pendaftaran Pegawai Mandiri	Mengizinkan pendaftaran akun pegawai baru melalui halaman /register.	2026-11-15 23:00:31.617461+00
checkpoint_write	t	Input Checkpoint Operasional	Mengaktifkan pencatatan paket baru dan update checkpoint. Nonaktifkan untuk mode baca-saja saat pemeliharaan.	2026-11-23 04:06:58.350776+00
public_tracking	t	Layanan Lacak Publik	Mengizinkan pelanggan melacak nomor resi pada halaman /lacak tanpa login.	2026-12-07 02:43:10.889675+00
\.


ALTER TABLE public.system_settings ENABLE TRIGGER ALL;

--
-- Data for Name: tariffs; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.tariffs DISABLE TRIGGER ALL;

COPY public.tariffs (origin_zone_id, dest_zone_id, service_code, base_price, per_kg, eta_min_days, eta_max_days) FROM stdin;
1	1	REG	9000	3000	1	2
1	2	REG	9000	3000	1	2
1	3	REG	12000	4000	2	3
1	4	REG	15000	5000	3	4
1	5	REG	15000	5000	3	4
2	1	REG	9000	3000	1	2
2	2	REG	9000	3000	1	2
2	3	REG	12000	4000	2	3
2	4	REG	12000	4000	2	3
2	5	REG	15000	5000	3	4
3	1	REG	12000	4000	2	3
3	2	REG	12000	4000	2	3
3	3	REG	9000	3000	1	2
3	4	REG	15000	5000	3	4
3	5	REG	15000	5000	3	4
4	1	REG	15000	5000	3	4
4	2	REG	12000	4000	2	3
4	3	REG	15000	5000	3	4
4	4	REG	12000	4000	2	3
4	5	REG	19000	6500	4	5
5	1	REG	15000	5000	3	4
5	2	REG	15000	5000	3	4
5	3	REG	15000	5000	3	4
5	4	REG	19000	6500	4	5
5	5	REG	12000	4000	2	3
1	1	EXP	14500	4500	1	1
1	2	EXP	14500	4500	1	1
1	3	EXP	19000	6000	1	2
1	4	EXP	24000	7500	2	3
1	5	EXP	24000	7500	2	3
2	1	EXP	14500	4500	1	1
2	2	EXP	14500	4500	1	1
2	3	EXP	19000	6000	1	2
2	4	EXP	19000	6000	1	2
2	5	EXP	24000	7500	2	3
3	1	EXP	19000	6000	1	2
3	2	EXP	19000	6000	1	2
3	3	EXP	14500	4500	1	1
3	4	EXP	24000	7500	2	3
3	5	EXP	24000	7500	2	3
4	1	EXP	24000	7500	2	3
4	2	EXP	19000	6000	1	2
4	3	EXP	24000	7500	2	3
4	4	EXP	19000	6000	1	2
4	5	EXP	30500	10000	2	3
5	1	EXP	24000	7500	2	3
5	2	EXP	24000	7500	2	3
5	3	EXP	24000	7500	2	3
5	4	EXP	30500	10000	2	3
5	5	EXP	19000	6000	1	2
1	1	KRG	25000	3500	1	2
1	2	KRG	28000	4000	2	3
1	3	KRG	32000	4500	2	3
1	4	KRG	36000	5000	2	4
1	5	KRG	40000	5500	3	5
2	1	KRG	28000	4000	2	3
2	2	KRG	26000	3800	1	2
2	3	KRG	32000	4500	2	3
2	4	KRG	35000	4800	2	4
2	5	KRG	40000	5500	3	5
3	1	KRG	32000	4500	2	3
3	2	KRG	32000	4500	2	3
3	3	KRG	27000	3800	1	2
3	4	KRG	36000	5000	2	4
3	5	KRG	38000	5200	2	4
4	1	KRG	36000	5000	2	4
4	2	KRG	35000	4800	2	4
4	3	KRG	36000	5000	2	4
4	4	KRG	28000	4000	1	2
4	5	KRG	44000	6000	3	5
5	1	KRG	40000	5500	3	5
5	2	KRG	40000	5500	3	5
5	3	KRG	38000	5200	2	4
5	4	KRG	44000	6000	3	5
5	5	KRG	30000	4200	1	3
1	1	SDY	12000	4500	0	1
2	2	SDY	12000	4500	0	1
3	3	SDY	12000	4500	0	1
4	4	SDY	12000	4500	0	1
5	5	SDY	12000	4500	0	1
1	2	SDY	18000	5500	0	1
1	3	SDY	18000	5500	0	1
1	4	SDY	18000	5500	0	1
1	5	SDY	18000	5500	0	1
2	1	SDY	18000	5500	0	1
2	3	SDY	18000	5500	0	1
2	4	SDY	18000	5500	0	1
2	5	SDY	18000	5500	0	1
3	1	SDY	18000	5500	0	1
3	2	SDY	18000	5500	0	1
3	4	SDY	18000	5500	0	1
3	5	SDY	18000	5500	0	1
4	1	SDY	18000	5500	0	1
4	2	SDY	18000	5500	0	1
4	3	SDY	18000	5500	0	1
4	5	SDY	18000	5500	0	1
5	1	SDY	18000	5500	0	1
5	2	SDY	18000	5500	0	1
5	3	SDY	18000	5500	0	1
5	4	SDY	18000	5500	0	1
\.


ALTER TABLE public.tariffs ENABLE TRIGGER ALL;

--
-- Name: audit_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.audit_log_id_seq', 117, true);


--
-- Name: cities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cities_id_seq', 66, true);


--
-- Name: districts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.districts_id_seq', 666, true);


--
-- Name: emp_seq_adm; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.emp_seq_adm', 100, false);


--
-- Name: emp_seq_kur; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.emp_seq_kur', 16, true);


--
-- Name: emp_seq_opr; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.emp_seq_opr', 8, true);


--
-- Name: emp_seq_spv; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.emp_seq_spv', 5, true);


--
-- Name: hubs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.hubs_id_seq', 55, true);


--
-- Name: proofs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.proofs_id_seq', 325, true);


--
-- Name: shipment_assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shipment_assignments_id_seq', 68, true);


--
-- Name: tracking_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tracking_events_id_seq', 36357, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 52, true);


--
-- Name: vehicle_models_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vehicle_models_id_seq', 31, true);


--
-- Name: villages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.villages_id_seq', 8494, true);


--
-- PostgreSQL database dump complete
--
