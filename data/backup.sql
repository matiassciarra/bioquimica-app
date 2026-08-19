--
-- PostgreSQL database dump
--

\restrict b4y8XVt1gnV3xMBiumQAezSKnwohG58QHiCKFnosg1L6mosdvXreaHTMym4ZXFQ

-- Dumped from database version 16.11 (Debian 16.11-1.pgdg13+1)
-- Dumped by pg_dump version 16.11 (Debian 16.11-1.pgdg13+1)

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
-- Data for Name: nomenclador_febico; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (1, '0001', 'HEMOGRAMA COMPLETO', 2.50, 'Hematología', 'Ayuno de 8 horas.', '{HGM,"FORMULA LEUCOCITARIA","RECUENTO GLOBULAR"}', true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (2, '0660', 'GLUCEMIA', 1.20, 'Química Clínica', 'Ayuno estricto de 8 a 10 horas.', '{GLUCOSA,GLU}', true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (3, '0982', 'TSH (TIROTROFINA ULTRASENSIBLE)', 8.00, 'Endocrinología', 'Ayuno de 8 horas. Suspender medicación tiroidea antes de la extracción (tomarla post-extracción).', '{TIROTROFINA,"HORMONA TIROIDEA"}', true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (4, '0123', 'ORINA COMPLETA', 1.50, 'Orinas', 'Recolectar la primera orina de la mañana o con al menos 3 horas de retención en frasco estéril. Higienizar la zona previamente.', '{ORINA,"SEDIMENTO URINARIO"}', true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (5, '660057', 'ANTITRIPSINA, Alfa 1 (α1 AT) - Líq. Pleural o Mat. Fecal o
Sérica - C/U - (por I.D.-Cuantitativa)', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (6, '660139', 'CARBONICO, ANDHIDRICO - (PCO2)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (8, '660300', 'ESTRADIOL (E2) - sérico', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (9, '660404', 'GASES EN SANGRE , PCO2 y PO2 .', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (11, '660716', 'OXIGENO, PO2 - sangre arterial.', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (12, '660866', 'TIROXINA TOTAL - T4', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (13, '660867', 'TIROXINA EFECTIVA - LIBRE (FT4 / T4L)', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (14, '660878', 'TRIIODOTIRONINA TOTAL - T3', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (15, '660938', 'VITAMINA B12.', 12.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (16, '661070', 'HEMOGLOBINA GLICOSILADA (Hb A1C)', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (17, '661115', 'MARCADOR TUMORAL de OVARIO (CA 125)', 125.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (18, '661120', 'MARCADOR TUMORAL de MAMA (CA 15. 3)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (19, '661125', 'MARCADOR TUMORAL de COLON (CA 19. 9)', 19.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (20, '660001', 'ACTO BIOQUÍMICO', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (21, '660005', 'ACIDO BASE, Estado
Acido Base (EAB).', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (22, '660102', 'BACILOSCOPÍA
DIRECTA Y CULTIVO.', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (23, '660193', 'CREATININA,
CLEARENCE DE
DEPURACIÓN.', 24.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (24, '660245', 'CHAGAS, SEROLOGÍA -
CONFIRMATORIO.', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (25, '660273', 'DOMICILIO A MÁS DE
DOS (2) Kms. -
ADICIONAL por c/Km.', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (26, '660349', 'FÍSICO QUÍMICO,
Examen de Exudados,
Trasudados.', 660594.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (27, '660373', 'FUNCIONAL DE
MATERIA FECAL -
básico.
Sinonimia:
EXAMEN FISICO-
QUIMICO Y
MICROSCÓPICO DE
MATERIA FECAL.', 24.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (28, '660413', 'GLUCOSA, PRUEBA DE
SOBRECARGA.', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (29, '660430', 'GRAHAM, TEST DE.', 7.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (30, '660620', 'LÍQUIDO DE PUNCIÓN.', 660594.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (31, '661136', 'MONITOREO DE
FÁRMACOS PARA
ENFERMEDADES
CRÓNICAS II
(Anticonvulsivantes II).', 5.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (32, '661137', 'MONITOREO DE
FÁRMACOS PARA
ENFERMEDADES
CRÓNICAS III
(Anticonvulsivantes III).', 667070.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (33, '661160', 'TORCH', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (35, '661200', 'URGENCIAS.', 661200.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (36, '662002', 'ADMINISTRACIÓN,
carga por validación de
afiliación.', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (37, '662495', 'Alfa 1 ANTITRIPSINA, CLEARENCE de (α1 AT - Clearence) -
M.F. / sérica.', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (38, '662675', 'ANDROSTENEDIONA, Delta 4- (∆4)', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (39, '663159', 'BRUCELLAS, TEST DE WRIGHT, con 2-Mercaptoetanol (W-
2ME)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (41, '663239', 'CA 21-1 (MARCADOR TUMORAL de PULMÓN) - CYFRA
21-1', 21.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (42, '663717', 'CITOMEGALOVIRUS, ANTIGENEMIA (CMV - PP65)', 65.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (43, '663880', 'COCLEARES, Ac. Anti- (Anti- P68 KDA) (Western Blot)', 68.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (44, '663922', 'COMPLEMENTO C1Q (PROTEINA 11S)', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (45, '665016', 'ESTRADIOL BIODISPONIBLE (E2 Biodisponible)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (46, '665546', 'GANGLIOSIDOS PANEL, Ac. (IgG + IgM) GM1 Asialo,
GM2, GD1A, GD1b, GQ1b', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (50, '665802', 'HEMOGLOBINA A1 (Hb-A1) Electroforesis', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (51, '665811', 'HEMOGLOBINA A2 (HbA2) (Cromatografía/Intercambio
Iónico)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (52, '665868', 'HEPARINA, Ac. Anti- (PFA4)', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (53, '666028', 'HER 2 / neu - ErbB2', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (54, '666034', 'HERPES SIMPLEX, 1 / 2 - Antic. Totales (IFI)', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (55, '666037', 'HERPES SIMPLEX, 1 / 2 - PCR', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (56, '666040', 'HERPES SIMPLEX 1, Ac. IgA Anti-', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (57, '666042', 'HERPES SIMPLEX 1, Ac. IgG ó Totales Anti-', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (58, '666050', 'HERPES SIMPLEX 1, Ac. IgM Anti-', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (59, '666059', 'HERPES SIMPLEX 2, Ac. IgA Anti-', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (60, '666067', 'HERPES SIMPLEX 2, Ac. IgG ó Totales Anti-', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (61, '666076', 'HERPES SIMPLEX 2, Ac. IgM Anti-', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (62, '666093', 'HERPES VIRUS 6 HUMAN, Ac. IgG (HHV6-IgG) Anti-', 6.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (63, '666096', 'HERPES VIRUS 6 HUMAN, Ac. IgM (HHV6-IgM) Anti-', 6.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (64, '666110', 'HERPES VIRUS 7, Ac. IgG Anti- HHV', 7.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (65, '666113', 'HERPES VIRUS 7, Ac. IgM Anti- HHV', 7.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (66, '666554', 'Hu (ANNA-1) Ac. Anti-', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (67, '666711', 'INDICE de FUNCIÓN RENAL', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (68, '666730', 'INFLUENZA A, ANTIGENOS (Ags.) Suptipo H1N1 -
Material: hisopado nasal / faríngeo / aspirados', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (69, '666732', 'INFLUENZA A, ANTIGENOS (Ags.) Suptipo H1N1 -
Material: hisopado nasal / faríngeo / aspirados - PCR', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (70, '666947', 'LC-1, Ac. Anti-', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (71, '667571', 'MITOCONDRIAL M2, Ac. Anti- (AMA M2)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (72, '667751', 'NEONATAL, 17-HIDROXIPROGESTERONA (17-HO-Pg-
Neo)', 17.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (73, '668580', 'PROGESTERONA 17-HIDROXI (17-OH-Pg)', 17.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (74, '668627', 'PROTEÍNA del EPIDÍDIMO HUMANO 4 (HE4)', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (75, '668656', 'PROTEINASA 3 (PR3), Ac. Anti-', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (76, '668780', 'REARREGLO DEL IGH/FGFR3, Estudio para (FISH)', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (77, '668853', 'Ri (ANNA-2), Ac. Anti- (NEURONAL NUCLEAR-2)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (78, '669102', 'SÍNDROMES MIELOPROLIFERATIVOS -
FENOTIPIFICACIÓN.- Jak 2 (JANUS QUINASA 2)', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (79, '669118', 'SOMATOMEDINA C- IGFB1', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (80, '669120', 'SOMATOMEDINA - IGFBP-3 - (Insulin Like Growth Factor
Bind, Prot 3)', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (81, '669661', 'TRIIODOTIRONINA Libre (T3L)', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (82, '669879', 'VITAMINA B1 (TIAMINA)', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (83, '669887', 'VITAMINA B6 (PIRIDOXINA)', 6.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (84, '669913', 'VITAMINA D3 (25-HIDROXICALCIFEROL O
COLECALCIFEROL)', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (85, '669960', 'Yo (PCA-1), Ac. Anti-', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (86, '662001', 'ABC
ACTO
BIOQUÍMICO
COMPLEMENTARIO', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (87, '662745', 'ANTIGENOS VIRALES -
PANEL de
RESPIRATORIOS -
BÁSICO', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (88, '662749', 'ANTIGENOS VIRALES -
PANEL de
RESPIRATORIOS - PCR
BÁSICO', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (89, '662751', 'ANTIGENOS VIRALES -
PANEL de
RESPIRATORIOS - PCR
EXTENDIDO', 1.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (90, '663538', 'CD, SUBPOBLACION
LINFOCITARIA
Citometría de Flujo
(C/U)', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (91, '666722', 'INDICE de RESORCIÓN
OSEA.', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (92, '666939', 'LACTOSA, TOLERANCIA
A LA', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (93, '667775', 'SCREENING
NEONATAL AMPLIADO
POR ESPECTROMETRIA
DE MASA EN TANDEM
(PESQUISA NEONATAL
AMPLIADA POR
ESPECTROMETRIA DE
MASA EN TANDEM):
Aminoácidos y
Acilcarnitinas', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (97, '669127', 'SREPTOCOCCUS BETA-
HEMOLÍTICO
Grupo B - Prenatal', 35.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (98, '669672', 'TRIPLE TEST', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (99, '669787', 'VAGINAL, BALANCE
DEL CONTENIDO
(BACOVA)', 400.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (100, '15465', '29/09/1960', 28.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (101, '22990', 'Ley de Sangre', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (102, '23798', 'Ley de Sida
Declárase de interés nacional a la lucha contra el síndrome de
inmunodeficiencia adquirida, entendiéndose por tal la detección e
investigación de sus agentes causales, el diagnóstico y tratamiento
de la enfermedad, su prevención, asistencia y rehabilitación,
incluyendo la de sus patologías derivadas, como así también las
medidas tendientes a evitar su propagación, en primer lugar la
educación de la población.', 16.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (103, '25326', 'Ley de Protección de Datos Personales', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (104, '25543', 'Ley de test diagnóstico del virus de inmunodeficiencia
humana a toda mujer embarazada
Establécese la obligatoriedad del ofrecimiento del test diagnóstico
del virus de inmunodeficiencia humana, a toda mujer embarazada
como parte del cuidado prenatal normal.', 27.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (105, '26279', 'Ley de Pesquisa Neonatal', 8.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (106, '26281', 'Ley de Prevención y Control del Chagas
Declárase de interés nacional y asígnase carácter prioritario, dentro
de la política nacional de salud del Ministerio de Salud, y en el marco
de la estrategia de Atención Primaria de la Salud, a la prevención y
control de todas las formas de transmisión de la enfermedad de
Chagas, hasta su definitiva erradicación de todo el territorio nacional.', 8.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (107, '26369', 'Ley de test de detección de estreptococo Grupo B', 16.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (108, '26529', 'Ley de Derechos del Paciente
El ejercicio de los derechos del paciente, en cuanto a la autonomía
de la voluntad, la información y la documentación clínica, se rige por
la presente ley.', 21.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (109, '26588', 'Ley de Celiaquía
Declárase de interés nacional la atención médica, la investigación
clínica y epidemiológica, la capacitación profesional en la detección
temprana, diagnóstico y tratamiento de la enfermedad celíaca, su
difusión y el acceso a los alimentos libres de gluten.', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (110, '26862', 'Ley de Fertilización Asistida
La presente ley es de orden público y tiene por objeto regular la
utilización y el acceso de las personas a las Técnicas de Reproducción
Humana Asistida.', 5.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (111, '27232', 'Ley NBU', 26.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (112, '2012002', 'Plan médico obligatorio de emergencia
Apruébase el Programa Médico Obligatorio de Emergencia (PMOE)
integrado por el conjunto de prestaciones básicas esenciales
garantizadas por los Agentes del Seguro de Salud comprendidos en
el artículo 1º de la Ley Nº 23660.', 9.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (113, '1022011', 'Enfermedad Celíaca', 2.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (114, '660041', 'ANTICUERPOS ANTIMEMBRANA BASAL', 16.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (115, '660042', 'ANTICUERPO ANTIMUSCULO LISO (ASMA)', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (116, '660049', 'ANTIDESIXIRRIBONUCLEASA - ADNEASA – Anti-DNA.', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (117, '660055', 'ANTIMITOCONDRIALES , ANTICUERPOS (AMA)', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (118, '660056', 'ANTINUCLEARES ANTICUERPOS (FAN / ANA / AAN)', 11.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (119, '660108', 'BENCE- JONES, PROTEINAS de (HPLC / IMF)', 300.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (120, '660151', 'CERULOPLASMINA.', 8.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (121, '660483', 'HIDATIDOSIS (HAI)', 13.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (122, '660484', 'HIDATIDOSIS, Ac. IgG ó Totales Anti-', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (123, '660536', 'INMUNOELECTROFORESIS LIQUIDOS BIOLOGICOS o URINARIA
(orina 24 hs.).', 162.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (124, '660538', 'INMUNOGLOBULINA D (IgD)', 175.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (125, '660613', 'LIPASA, sérica.', 12.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (126, '660615', 'LIPIDOGRAMA (Electroforético).', 13.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (127, '660662', 'METANEFRINAS FRACCIONADAS URINARIAS', 50.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (128, '660764', 'PROTEINOGRAMA ELECTROFORÉTICO, en suero', 22.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (129, '660766', 'PROTEINOGRAMA - líquidos biológicos', 22.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (130, '660833', 'SANGRE OCULTA - materia fecal (SOMF) - inmunológico', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (131, '660923', 'UROPROTEINOGRAMA', 60.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (132, '660981', 'ZINC ERITROCITARIO - PROTOPORFIRINA.', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (133, '660982', 'ZINC (Zn) - sérico.', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (134, '661180', 'STREPTOCOCCUS -HEMOLÍTICO Grupo "A", TEST RAPIDO en
FAUCES para', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (135, '662863', 'BANDAS OLIGOCLONALES, en L.C.R. / Suero', 425.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (136, '663067', 'BIOTINA', 300.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (137, '663254', 'CADENA LIVIANA KAPPA, LIBRE (Nefelometría)', 160.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (138, '663257', 'CADENA LIVIANA LAMBDA, LIBRE (Nefelometría)', 160.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (139, '663734', 'CITOPLASMA DE NEUTROFILO, Ac. Anti- c/u (ANCA C, P - c/u)', 47.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (140, '664196', 'CROSS MATCH, CONTRA PANEL', 412.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (141, '664632', 'ENDOMISIO, Ac. IgA Anti- (EMA IgA)', 25.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (142, '664640', 'ENDOMISIO, Ac. IgG Anti- (EMA IgG)', 25.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (143, '665102', 'FACTOR V LEIDEN - PCR', 110.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (144, '665273', 'FILIACIÓN ESTUDIO DNA EXTRA (por cada uno agregado)', 275.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (145, '665281', 'FILIACIÓN ESTUDIO DNA HASTA 3', 800.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (146, '665503', 'GAD, Ac. Anti- Glutamico Acid Decarboxilase (ÁCIDO
GLUTÁMICO DESCARBOXILASA, Ac. Anti-)', 60.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (7, '660179', 'COMPLEMENTO, ACTIVIDAD TOTAL.- COMPLEMENTO 50%
LISIS (CH-50)', 50.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (10, '660702', 'NUCLEOTIDASA - 5'' N', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (40, '663230', 'C1 INHIBIDOR (C1 INHIBIDOR INMUNOLÓGICO)', 180.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (147, '665785', 'HEMOCROMATOSIS, Gen HFE - PCR (HEMOCROMATOSIS
HEREDITARIA Gen HFE-CROMOSOMA 6)', 330.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (148, '666560', 'IA 2, Ac. Anti- (Ac. Anti- TIROSINFOSFATASA 2)', 100.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (149, '666587', 'IgA BC - LCR - INMUNOGLOBULINA A Baja Concentración en
Líquido Céfalo Raquídeo.', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (150, '666589', 'IgA BC - saliva - INMUNOGLOBULINA A Baja Concentración en
saliva.', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (151, '666657', 'IgG - INMUNOGLOBULINA G, Subclases (Modulo 4 Subclases)', 875.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (152, '666848', 'INMUNOFIJACIÓN - LCR', 162.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (153, '666850', 'INMUNOFIJACIÓN - sérica', 162.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (154, '666852', 'INMUNOFIJACIÓN - urinaria', 162.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (155, '666862', 'INSULINA, Ac. Anti- (Ac. Anti- IAA)', 46.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (156, '666905', 'ISLOTE LANGERHANS PANCREÁTICOS, Ac. Anti- (ICA)', 62.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (157, '667170', 'LIPASA - urinaria (Lipasuria)', 12.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (158, '667460', 'METILENTETRAHIDROFOLATO REDUCTASA (MTHRT)- PCR', 130.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (159, '668286', 'PEPTIDO INTESTINAL VASOACTIVO (VIP)', 875.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (160, '668387', 'PLASMINÓGENO, INHIBIDOR del ACTIVADOR TISULAR del (PAI -
AIP) (Molecular)', 130.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (161, '668691', 'PROTROMBINA 20.210', 110.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (162, '669637', 'TRANSLOCACIÓN, varias - cualitativa (c/u)', 262.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (163, '669905', 'VITAMINA D (1,25-DIHIDROXICOLECALCIFEROL O CALCITRIOL
- 1,25-VITAMINA D', 135.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (164, '1717', 'nan', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (165, '5050', 'nan', 9.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (166, '1000', 'ANTIGENO PROSTATICO ESPECÍFICO TOTAL  -  PSA-t', 18.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (167, '1001', 'ACTO BIOQUÍMICO DE INTERNACION - (ABI)', 6.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (168, '1015', 'CD4 - CD8 - Sub Población linfocitaria por Citom. de flujo (c/u)', 23.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (169, '1020', 'CHLAMYDIAS PNEUMONIAE, Ac. Anti- IgG', 18.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (170, '1025', 'CITOMEGALOVIRUS, Ac. IgG Anti- (CMV-IgG)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (171, '1030', 'CITOMEGALOVIRUS, Ac. IgM Anti- (CMV-IgM)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (172, '1035', 'COLESTEROL HDL (HDL-C)', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (173, '1040', 'COLESTEROL LDL (LDL-C)', 4.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (174, '1045', 'CREATINFOSFOQUINASA, ISOENZIMA MB (CKMB / CPKMB)', 10.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (175, '1050', 'DROGAS de ABUSO SCREENING  (c/u)', 17.50, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (176, '1055', 'EPSTEIN BARR, Ac. IgG/Totales Anti- (VEB / VCA IgG)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (177, '1060', 'EPSTEIN BARR, Ac. IgM Anti- (VEB / VCA IgM)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (178, '1065', 'FRUCTOSAMINA.', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (179, '1070', 'HEMOGLOBINA GLICOSILADA (Hb A1C)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (180, '1075', 'HEPATITIS A, Ac. IgM Anti-  (HAV IgM)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (181, '1080', 'HEPATITIS B, Ac. Anti- "Core"  IgG  (HBc -IgG )', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (182, '1085', 'HEPATITIS B, Antigeno e (Ag.HBe)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (183, '1086', 'HEPATITIS B, Antígeno de Superficie  (Ag.HBs )', 12.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (184, '1090', 'HEPATITIS B, Ac. de Superficie Anti- (HBsAc)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (185, '1095', 'HEPATITIS C, Ac. IgG Anti-  (HCV Ac IgG)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (186, '1100', 'HIDATIDOSIS, DOBLE INMUNOELECTROFORESIS (Arco 5 / DD5)', 22.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (187, '1105', 'HIV, CARGA VIRAL.', 160.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (188, '1110', 'HIV, WESTERN- BLOT', 100.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (189, '1115', 'MARCADOR TUMORAL de OVARIO (CA 125)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (190, '1120', 'MARCADOR TUMORAL de MAMA (CA 15. 3)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (191, '1125', 'MARCADOR TUMORAL de COLON (CA 19. 9)', 20.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (192, '1130', 'MICROALBUMINURIA / ALBUMINA URINARIA', 12.50, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (193, '1134', 'MONITOREO de FARMACOS para ENF. CRONICAS (Anticonvulsivantes)', 19.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (194, '1135', 'MONITOREO de FARMACOS para ENF. CRONICAS (Anticonvulsivantes)', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (195, '1136', 'MONITOREO de FARMACOS para ENF. CRONICAS  (Cafeína o Lamotrigina)', 24.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (196, '1140', 'MYCOPLASMA PNEUMONIAE Ac Anti-IgG', 18.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (197, '1142', 'PREPARACIÓN DE SANGRE A TRANSFUNDIR (MÓDULO TRANSFUSIONAL)', 118.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (198, '1145', 'RUBEOLA, Ac. IgG Anti-', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (199, '1150', 'RUBEOLA, Ac. IgM Anti-', 15.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (200, '1160', 'TORCH  (Toxoplasmosis , Rubeola, Citomegalovirus y Herpes 1 y 2 )', 50.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (201, '1170', 'SUBUNIDAD BETA de GONADOTROFINA CORIONICA (cualitativa) - HCG o BHCG', 8.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (202, '1175', 'SUBUNIDAD BETA de GONADOTROFINA CORIONICA (cuantitativa) - HCG o BHCG', 14.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (203, '1180', 'TEST RAPIDO en FAUCES para STREPTOCOCCUS Beta-HEMOLÍTICO Grupo "A"', 12.50, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (204, '1185', 'TESTOSTERONA BIODISPONIBLE', 25.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (205, '1190', 'TIROTROFINA ULTRASENSIBLE  (TSH-Ultrasensible)', 9.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (206, '1196', 'SCREENING NEONATAL x 6 (TSH, FENIL ALANINA y TIR -BIOTINIDASA, GALACTOSEMIA y 17-HO-PROGESTERONA - Neonatales)', 43.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (207, '1200', 'URGENCIAS.-', 3.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (95, '668332', 'PESTICIDAS
ORGANOCLORADOS
(plaguicidas), urinarios', 4.40, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (34, '661196', 'SCREENING NEONATAL x 6 (TSH, FENIL ALANINA y TIR -
BIOTINIDASA, GALACTOSEMIA y 17-HO-PROGESTERONA -
Neonatales)', 62.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (47, '665787', 'HEMOCROMATOSIS, MUTACIÓN Gen C282Y - PCR', 110.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (48, '665789', 'HEMOCROMATOSIS, MUTACIÓN Gen H63D - PCR', 110.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (49, '665791', 'HEMOCROMATOSIS, MUTACIÓN Gen S65C - PCR', 110.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (94, '667999', 'PANEL HEPÁTICO INMUNOLÓGICO', 200.00, NULL, NULL, NULL, true);
INSERT INTO public.nomenclador_febico (id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active) VALUES (96, '669026', 'SENSIBILIDAD ALIMENTARIA, PANEL de Ac. IgG Anti-', 425.00, NULL, NULL, NULL, true);


--
-- Name: nomenclador_febico_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.nomenclador_febico_id_seq', 207, true);


--
-- PostgreSQL database dump complete
--

\unrestrict b4y8XVt1gnV3xMBiumQAezSKnwohG58QHiCKFnosg1L6mosdvXreaHTMym4ZXFQ

