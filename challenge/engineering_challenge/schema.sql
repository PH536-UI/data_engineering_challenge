--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9 (Ubuntu 16.9-1.pgdg22.04+1)
-- Dumped by pg_dump version 16.9 (Ubuntu 16.9-1.pgdg22.04+1)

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
-- Name: status_proposta; Type: TYPE; Schema: public; Owner: -
--

\c banvic

CREATE TYPE public.status_proposta AS ENUM (
    'Enviada',
    'Validação documentos',
    'Aprovada',
    'Reprovada',
    'Em análise'
);


--
-- Name: tipo_agencia; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tipo_agencia AS ENUM (
    'Digital',
    'Física'
);


--
-- Name: tipo_cliente; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tipo_cliente AS ENUM (
    'PF',
    'PJ'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: agencias; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agencias (
    cod_agencia integer NOT NULL,
    nome character varying(255) NOT NULL,
    endereco text,
    cidade character varying(255),
    uf character(2),
    data_abertura date,
    tipo_agencia public.tipo_agencia
);


--
-- Name: clientes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clientes (
    cod_cliente integer NOT NULL,
    primeiro_nome character varying(255) NOT NULL,
    ultimo_nome character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    tipo_cliente public.tipo_cliente,
    data_inclusao timestamp with time zone,
    cpfcnpj character varying(18) NOT NULL,
    data_nascimento date,
    endereco text,
    cep character varying(9)
);


--
-- Name: colaborador_agencia; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.colaborador_agencia (
    cod_colaborador integer NOT NULL,
    cod_agencia integer NOT NULL
);


--
-- Name: colaboradores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.colaboradores (
    cod_colaborador integer NOT NULL,
    primeiro_nome character varying(255) NOT NULL,
    ultimo_nome character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    cpf character varying(14) NOT NULL,
    data_nascimento date,
    endereco text,
    cep character varying(9)
);


--
-- Name: contas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contas (
    num_conta bigint NOT NULL,
    cod_cliente integer,
    cod_agencia integer,
    cod_colaborador integer,
    tipo_conta public.tipo_cliente,
    data_abertura timestamp with time zone,
    saldo_total numeric(15,2),
    saldo_disponivel numeric(15,2),
    data_ultimo_lancamento timestamp with time zone
);


--
-- Name: propostas_credito; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.propostas_credito (
    cod_proposta integer NOT NULL,
    cod_cliente integer,
    cod_colaborador integer,
    data_entrada_proposta timestamp with time zone,
    taxa_juros_mensal numeric(5,4),
    valor_proposta numeric(15,2),
    valor_financiamento numeric(15,2),
    valor_entrada numeric(15,2),
    valor_prestacao numeric(15,2),
    quantidade_parcelas integer,
    carencia integer,
    status_proposta public.status_proposta
);


--
-- Data for Name: agencias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agencias (cod_agencia, nome, endereco, cidade, uf, data_abertura, tipo_agencia) FROM stdin;
7	Agência Digital	Av. Paulista, 1436 - Cerqueira César, São Paulo - SP, 01310-916	São Paulo	SP	2015-08-01	Digital
1	Agência Matriz	Av. Paulista, 1436 - Cerqueira César, São Paulo - SP, 01310-916	São Paulo	SP	2010-01-01	Física
2	Agência Tatuapé	Praça Sílvio Romero, 158 - Tatuapé, São Paulo - SP, 03323-000	São Paulo	SP	2010-06-14	Física
3	Agência Campinas	Av. Francisco Glicério, 895 - Vila Lidia, Campinas - SP, 13012-000	Campinas	SP	2012-03-04	Física
4	Agência Osasco	Av. Antônio Carlos Costa, 1000 - Bela Vista, Osasco - SP, 06053-014	Osasco	SP	2013-11-06	Física
5	Agência Porto Alegre	Av. Bento Gonçalves, 1924 - Partenon, Porto Alegre - RS, 90650-000	Porto Alegre	RS	2013-12-01	Física
6	Agência Rio de Janeiro	R. Sen. Dantas, 15 - Centro, Rio de Janeiro - RJ, 20031-202	Rio de Janeiro	RJ	2015-04-01	Física
8	Agência Jardins	Av. Brg. Faria Lima, 2491 - Jardim Paulistano, São Paulo - SP, 01452-000	São Paulo	SP	2018-01-09	Física
9	Agência Florianópolis	Av. Jorn. Rubéns de Arruda Ramos, 1280 - Centro, Florianópolis - SC, 88015-700	Florianópolis	SC	2019-10-09	Física
10	Agência Recife	Av. Conselheiro Aguiar, 4432 - Boa Viagem, Recife - PE, 51021-020	Recife	PE	2021-10-09	Física
\.


--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.clientes (cod_cliente, primeiro_nome, ultimo_nome, email, tipo_cliente, data_inclusao, cpfcnpj, data_nascimento, endereco, cep) FROM stdin;
28	Sabrina	Dias	moreiraemanuelly@example.org	PF	2017-04-03 13:11:00-03	357.081.496-39	2006-08-11	Praia de Duarte Vila Piratininga 81327-166 Fernandes das Pedras / SP	95140-704
674	Luiz Felipe	Dias	pedroferreira@example.org	PF	2021-02-10 10:27:00-03	085.196.374-93	1995-10-11	Avenida da Rosa, 654 João Paulo Ii 20295449 Nunes / AP	76516-765
693	Renan	Dias	ogomes@example.net	PF	2020-01-21 10:12:00-03	783.416.059-10	1948-11-19	Jardim de Rodrigues Ipiranga 14161-477 Duarte da Praia / RN	51779625
743	Clara	Dias	rafaelcorreia@example.org	PF	2019-05-06 08:39:00-03	589.237.610-95	1978-01-27	Colônia Thomas Silva, 9 Tupi B 15771-946 Fernandes / SP	19615792
769	André	Dias	danilo33@example.org	PF	2017-01-07 12:53:00-02	459.608.721-02	1990-08-25	Rua Correia, 889 Diamante 59123250 Aragão / RS	01672838
824	Heloísa	Dias	alanadias@example.org	PF	2016-01-07 10:26:00-02	536.981.240-33	1967-05-12	Favela de da Mata, 3 Conjunto Novo Dom Bosco 77145256 Vieira / MS	07814-131
884	Maria Julia	Dias	alvesmariana@example.net	PF	2017-08-06 08:01:00-03	150.438.926-33	1950-12-10	Esplanada Maria Luiza Ribeiro, 4 Conjunto Califórnia Ii 13748392 Moraes / ES	90221-380
899	Arthur	Dias	castropedro-lucas@example.net	PF	2021-10-17 10:00:00-03	509.481.762-02	1953-02-26	Ladeira Elisa da Rocha, 69 João Pinheiro 13964-513 Araújo da Prata / PB	44875-244
908	Vitor Gabriel	Dias	acardoso@example.com	PF	2021-04-02 07:22:00-03	158.406.379-39	1948-03-25	Passarela Lucca Castro, 73 Vila Paris 99268696 Farias / BA	42603-833
945	Caio	Dias	moraesmarina@example.org	PF	2016-05-10 10:56:00-03	975.860.431-75	1955-06-11	Fazenda Emanuel Gomes, 6 Cruzeiro 29428-910 Novaes / SP	23176352
5	Daniela	Lima	yago42@example.net	PF	2015-01-14 09:53:00-02	071.259.643-70	1994-03-04	Lago de Moraes, 592 Mirtes 10935-233 Nascimento de Peixoto / AL	96027-142
262	João Lucas	Lima	brunaduarte@example.org	PF	2019-10-19 08:14:00-03	358.702.964-47	1950-10-17	Rua João Lucas Freitas, 46 Vila Nova Cachoeirinha 2ª Seção 97602-589 Castro de Goiás / AC	29942-354
281	Enrico	Lima	fernandesbryan@example.net	PF	2016-06-27 12:06:00-03	180.746.392-31	1978-01-15	Praia Isabelly Martins, 7 Morro Dos Macacos 27993489 da Mota do Amparo / MS	97628-818
352	Carolina	Lima	maria-sophiacardoso@example.com	PF	2022-06-05 11:12:00-03	658.079.314-75	1948-07-19	Trecho de Campos, 54 Cônego Pinheiro 1ª Seção 77765-955 Novaes / AP	57113-154
387	Isaac	Lima	nicolecardoso@example.com	PF	2014-02-08 11:28:00-02	869.103.725-30	1945-07-22	Chácara Pietra Nascimento, 7 Apolonia 81600-416 Novaes das Pedras / AL	26119706
522	João Lucas	Lima	barbosamariana@example.org	PF	2016-11-05 11:26:00-02	740.963.251-80	1990-05-05	Avenida Mariana Rezende, 42 Fernão Dias 25175-265 Ramos / DF	80317732
729	Benjamin	Lima	kaiquepeixoto@example.net	PF	2020-08-21 07:13:00-03	095.421.876-02	1956-08-05	Avenida Luna Correia, 67 Outro 07065604 Correia / SP	77226042
887	Kevin	Lima	kamilly26@example.net	PF	2021-02-27 08:43:00-03	538.169.047-93	1950-07-09	Passarela Silva, 4 Vila Nova Cachoeirinha 2ª Seção 92334096 Alves do Oeste / ES	12716-003
70	Enrico	Melo	pedro-henriqueviana@example.org	PF	2021-02-18 12:23:00-03	418.962.035-15	1988-11-08	Esplanada Rezende, 82 Vila Minaslandia 86011416 Fernandes / SC	37988-526
226	Isabella	Melo	vramos@example.com	PF	2017-01-14 09:27:00-02	716.452.809-85	1952-10-01	Viela Theo Ramos, 14 Paquetá 59350-231 Pereira da Serra / SC	16954952
239	Bernardo	Melo	maria-alice61@example.net	PF	2017-02-25 13:31:00-03	327.459.861-55	1979-04-26	Fazenda Gomes, 81 Cidade Jardim Taquaril 81318-214 da Rocha do Galho / PE	51092202
265	Heitor	Melo	vitor-gabrielmonteiro@example.com	PF	2019-06-05 08:17:00-03	598.067.321-03	1989-10-25	Vila Gonçalves, 11 Pousada Santo Antonio 46466-651 Ferreira / GO	96975888
366	Pedro	Melo	arthurvieira@example.com	PF	2014-06-06 12:19:00-03	809.461.527-30	1978-03-21	Lago de Barros, 8 Sport Club 21887406 Monteiro das Flores / GO	73739-486
467	Gustavo Henrique	Melo	da-cunhabrenda@example.com	PF	2018-02-26 09:52:00-03	532.709.841-97	1999-10-12	Colônia de Ribeiro, 720 Ademar Maldonado 84104-262 Pereira / ES	50832-820
602	Thomas	Melo	mda-rocha@example.net	PF	2018-10-24 10:07:00-03	549.671.082-02	1991-08-25	Vila de Pereira, 48 Mantiqueira 16617426 Cardoso / BA	77360-182
691	Raquel	Melo	thiago84@example.net	PF	2020-07-15 13:46:00-03	874.351.602-53	1978-08-21	Sítio Enzo Fernandes Madre Gertrudes 07858527 da Cruz Verde / AP	51214338
783	Nicole	Melo	ericknogueira@example.com	PF	2015-09-21 08:35:00-03	602.143.987-22	1968-07-13	Sítio Teixeira, 99 Conjunto Jatoba 48852-845 Correia de Goiás / PI	49990438
786	Luna	Melo	oliveiradavi@example.net	PF	2019-01-21 12:29:00-02	125.386.974-09	1959-05-16	Morro Kaique Fogaça, 5 Barão Homem De Melo 2ª Seção 99410668 Fernandes / RN	84504002
792	Levi	Melo	da-cunhajoao-guilherme@example.net	PF	2018-12-08 10:54:00-02	061.947.285-58	1977-01-11	Vereda Vieira, 835 Baleia 98810617 Oliveira da Prata / BA	63158375
811	Yuri	Melo	mouralivia@example.com	PF	2018-08-06 08:04:00-03	943.162.708-69	1972-11-13	Estrada Nicole Moraes, 36 Vila Petropolis 83982453 Alves / TO	69025958
834	Luna	Melo	caldeiranicolas@example.com	PF	2015-03-25 11:02:00-03	416.287.395-09	1967-09-20	Vila Fernandes, 242 Vila Satélite 62724113 Fernandes da Mata / RJ	05254-597
911	Daniel	Melo	nicole57@example.com	PF	2011-09-22 09:17:00-03	576.184.902-01	1984-03-23	Vale Antônio Lima, 4 São João 47295-375 Nunes / PA	04065275
924	Melissa	Melo	samuelmonteiro@example.com	PF	2021-10-20 12:55:00-03	412.307.695-52	1988-07-08	Trecho Daniel Freitas Vila Dos Anjos 03780697 Nascimento / PB	47546-871
993	Beatriz	Melo	brendacaldeira@example.org	PF	2017-10-07 08:40:00-03	786.914.320-04	1998-03-16	Parque Rodrigues, 104 Nova America 72291173 Peixoto / TO	88422-547
56	Maria Luiza	Alves	souzasophie@example.org	PF	2022-09-21 11:40:00-03	428.691.053-98	1992-09-08	Loteamento Campos, 6 Dona Clara 75778-811 Pires das Flores / SP	87868-132
71	Luiza	Alves	sdias@example.com	PF	2013-12-14 11:59:00-02	578.962.410-30	1954-12-31	Via Augusto Moura, 59 Vila Independencia 2ª Seção 01782369 Vieira Grande / AL	67750-393
92	Daniel	Alves	carvalhofernando@example.com	PF	2017-02-03 13:31:00-02	923.540.671-43	1969-11-22	Alameda Maria Clara Lopes, 48 Alto Barroca 93067-803 Ramos da Serra / RJ	30314554
116	Isaac	Alves	fmoraes@example.com	PF	2014-10-17 10:19:00-03	783.290.516-68	1953-08-01	Setor Silveira, 9 Esperança 54390-541 Cavalcanti / PB	75462082
289	Maria Alice	Alves	renanmoura@example.net	PF	2022-12-11 11:34:00-03	826.703.591-59	1983-02-14	Lago da Cunha São Francisco Das Chagas 39623597 da Cunha / MS	11965-789
364	Miguel	Alves	bcarvalho@example.net	PF	2013-09-07 11:06:00-03	806.751.439-93	1967-07-30	Favela Mendes, 15 Cônego Pinheiro 1ª Seção 48858415 Ramos / PI	14157-016
381	Melissa	Alves	oliveiracecilia@example.net	PF	2016-10-21 13:50:00-02	753.481.029-97	1972-11-01	Parque Lucca Farias, 16 Vila Madre Gertrudes 3ª Seção 09192-662 da Rosa de da Cruz / RO	26941177
421	Mirella	Alves	luna28@example.com	PF	2020-04-24 07:07:00-03	903.648.527-47	1970-11-09	Loteamento Rodrigues, 869 Palmares 97692-838 da Cunha / AM	88078064
664	Clara	Alves	oliviasantos@example.org	PF	2017-11-12 13:21:00-02	421.603.795-06	1975-06-12	Distrito Ferreira, 19 São Luiz 77702611 Nascimento do Norte / RS	02434042
788	Lavínia	Alves	diogoramos@example.org	PF	2021-06-11 08:11:00-03	742.059.863-00	1954-01-02	Condomínio de Duarte, 4 Alta Tensão 2ª Seção 90644-133 Pereira / PA	25512578
829	Sarah	Alves	rauldas-neves@example.com	PF	2020-04-16 07:33:00-03	274.803.516-07	1946-09-06	Distrito de da Mota, 41 Aeroporto 74948002 da Cunha / PI	98200059
847	Thiago	Alves	bda-rocha@example.com	PF	2017-10-23 10:25:00-02	539.186.704-57	1976-09-25	Viaduto Laura Pinto, 5 Vila Santa Monica 1ª Seção 93180-322 da Rosa / SP	31500163
852	Isabelly	Alves	joao-lucas08@example.com	PF	2015-07-01 13:05:00-03	416.739.085-00	1983-10-20	Trecho de Barbosa, 9 Lagoinha Leblon 56609-518 Ferreira / ES	18876-575
991	Luiz Miguel	Alves	luana66@example.com	PF	2019-02-14 11:36:00-02	587.609.124-30	1964-10-26	Chácara de Moreira, 60 Olaria 22714-326 Ribeiro da Mata / AM	86294-895
90	João	Costa	nina62@example.com	PF	2014-05-15 10:06:00-03	926.057.138-30	1947-08-21	Feira de Teixeira, 4 Laranjeiras 89122-999 Pires / SP	38071-009
233	Catarina	Costa	joao-felipecorreia@example.org	PF	2014-12-02 12:14:00-02	603.751.829-77	1961-12-03	Passarela de da Conceição, 2 Centro 93490-179 Moraes de Oliveira / AL	38180255
356	Cecília	Costa	emilly14@example.org	PF	2014-01-13 09:30:00-02	092.813.567-59	1950-11-13	Lago de Jesus Esperança 91251916 da Cruz / SP	89813224
493	Laís	Costa	silveiralavinia@example.com	PF	2017-12-19 14:53:00-02	867.402.159-01	1992-05-08	Parque Moura Parque São José 91515-389 Nascimento / MG	98259-386
676	Maria Vitória	Costa	rochanina@example.org	PF	2016-04-25 12:44:00-03	182.954.037-88	1955-11-10	Jardim da Rocha, 65 Minaslandia 48773387 Araújo / BA	67484257
890	Maysa	Costa	ida-rosa@example.org	PF	2013-12-11 12:23:00-02	286.903.175-03	2001-06-17	Colônia Ferreira, 1 Suzana 76789911 Gomes da Praia / MT	07873-123
957	Beatriz	Costa	nascimentobruno@example.org	PF	2020-08-10 12:07:00-03	627.983.405-00	1974-10-21	Travessa de Sales, 37 Jardim América 26138-341 da Luz / PA	56424-819
38	Augusto	Cunha	cda-cunha@example.net	PF	2021-08-23 09:15:00-03	619.284.305-89	1984-07-01	Residencial de Vieira, 57 Conjunto Serra Verde 85249271 Rocha / MG	81473-142
55	Sophie	Cunha	oliveiravitor@example.com	PF	2016-11-10 12:25:00-02	521.934.708-04	1970-05-16	Passarela de Costela Senhor Dos Passos 66807-828 da Rocha / RJ	19744436
150	Pedro Lucas	Cunha	jesusjulia@example.com	PF	2021-11-04 08:27:00-03	385.417.629-55	2002-04-14	Distrito de Cardoso, 66 Vila Inestan 46530-625 Costela / ES	74907782
211	João Miguel	Cunha	davi-lucas04@example.net	PF	2021-03-10 09:41:00-03	351.678.904-20	1942-10-30	Praça de Campos, 98 São Salvador 91131699 Nunes / MT	07845-704
331	Vitória	Cunha	lopesemanuel@example.com	PF	2012-09-22 13:29:00-03	187.024.695-02	1967-01-15	Distrito de Gonçalves Inconfidência 55785823 da Mota de Moura / SP	11168371
452	Kevin	Cunha	dmonteiro@example.com	PF	2020-07-18 08:22:00-03	128.495.703-97	1954-12-27	Travessa de Cardoso Nossa Senhora Da Conceição 41836-383 Dias Alegre / SC	43803139
587	Mariana	Cunha	maria-eduarda57@example.org	PF	2019-09-06 12:59:00-03	903.251.768-68	1992-08-13	Campo Stella Ferreira Novo Ouro Preto 12789-557 Pires / PI	50946020
649	Clarice	Cunha	brenda34@example.net	PF	2016-04-11 10:35:00-03	631.528.049-89	1958-10-02	Viela Thales Santos, 133 Vila Santa Monica 2ª Seção 08043-756 Almeida Paulista / MT	37183-556
663	João Pedro	Cunha	carlos-eduardoda-luz@example.org	PF	2020-07-21 11:21:00-03	068.235.197-03	1977-06-17	Via Ferreira Vila Dos Anjos 28261187 Castro / RN	03481410
720	Lara	Cunha	t2homasbarbosa@example.com	PF	2021-03-23 07:56:00-03	780.629.134-22	1955-12-14	Setor de Rodrigues, 46 Santa Margarida 46508-985 Campos de Goiás / ES	70396-535
741	Gustavo	Cunha	correiaemanuelly@example.org	PF	2012-03-03 11:17:00-03	237.604.598-38	1955-11-13	Favela Luiz Otávio Santos Tupi B 43588859 Rezende da Mata / SC	77732-400
780	Thiago	Cunha	carvalhonicolas@example.com	PF	2018-02-05 09:35:00-02	352.748.691-73	1981-04-11	Avenida Gonçalves, 38 Ademar Maldonado 06852555 Ribeiro Alegre / PE	99956563
866	Brenda	Cunha	qcaldeira@example.net	PF	2019-06-22 10:36:00-03	936.475.821-82	1942-07-26	Esplanada Levi Barbosa, 216 
(Content truncated due to size limit. Use page ranges or line ranges to read remaining content)

