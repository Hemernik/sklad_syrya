-- 01. Создание таблиц и последовательностей базы данных «Склад сырья»
-- Выполнять первым, в базе данных с кодировкой UTF8.

CREATE TABLE "Остаток" (
    id_ostatok integer NOT NULL,
    id_material integer NOT NULL,
    id_sklad integer NOT NULL,
    "количество" numeric(12,3) DEFAULT 0 NOT NULL,
    "дата_обновления" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

CREATE SEQUENCE "Остаток_id_ostatok_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Остаток_id_ostatok_seq" OWNED BY "Остаток".id_ostatok;

CREATE TABLE "Перемещение" (
    id_peremeshenie integer NOT NULL,
    id_material integer NOT NULL,
    id_sklad_otkuda integer NOT NULL,
    id_sklad_kuda integer NOT NULL,
    id_user integer NOT NULL,
    "количество" numeric(12,3) NOT NULL,
    "дата_перемещения" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "комментарий" text,
    CONSTRAINT chk_different_warehouses CHECK ((id_sklad_otkuda <> id_sklad_kuda)),
    CONSTRAINT "Перемещение_количество_check" CHECK (("количество" > (0)::numeric))
);

CREATE SEQUENCE "Перемещение_id_peremeshenie_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Перемещение_id_peremeshenie_seq" OWNED BY "Перемещение".id_peremeshenie;

CREATE TABLE "Пользователь" (
    id_user integer NOT NULL,
    "логин" character varying(50) NOT NULL,
    "пароль_хэш" character varying(255) NOT NULL,
    "фио" character varying(150) NOT NULL,
    "роль" character varying(30) NOT NULL,
    "активен" boolean DEFAULT true
);

CREATE SEQUENCE "Пользователь_id_user_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Пользователь_id_user_seq" OWNED BY "Пользователь".id_user;

CREATE TABLE "Поставщик" (
    id_postavshik integer NOT NULL,
    "наименование" character varying(150) NOT NULL,
    "инн" character varying(12),
    "контактное_лицо" character varying(100),
    "телефон" character varying(20),
    email character varying(100)
);

CREATE SEQUENCE "Поставщик_id_postavshik_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Поставщик_id_postavshik_seq" OWNED BY "Поставщик".id_postavshik;

CREATE TABLE "Приход" (
    id_prihod integer NOT NULL,
    id_material integer NOT NULL,
    id_sklad integer NOT NULL,
    id_postavshik integer,
    id_user integer NOT NULL,
    "количество" numeric(12,3) NOT NULL,
    "цена" numeric(12,2),
    "дата_прихода" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "номер_накладной" character varying(50),
    "комментарий" text,
    CONSTRAINT "Приход_количество_check" CHECK (("количество" > (0)::numeric))
);

CREATE SEQUENCE "Приход_id_prihod_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Приход_id_prihod_seq" OWNED BY "Приход".id_prihod;

CREATE TABLE "Расход" (
    id_rashod integer NOT NULL,
    id_material integer NOT NULL,
    id_sklad integer NOT NULL,
    id_user integer NOT NULL,
    "количество" numeric(12,3) NOT NULL,
    "дата_расхода" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "цех_получатель" character varying(100) NOT NULL,
    "основание" character varying(255),
    "комментарий" text,
    CONSTRAINT "Расход_количество_check" CHECK (("количество" > (0)::numeric))
);

CREATE SEQUENCE "Расход_id_rashod_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Расход_id_rashod_seq" OWNED BY "Расход".id_rashod;

CREATE TABLE "Склад" (
    id_sklad integer NOT NULL,
    "наименование" character varying(100) NOT NULL,
    "адрес" character varying(255),
    "тип_склада" character varying(50) NOT NULL,
    "активен" boolean DEFAULT true
);

CREATE SEQUENCE "Склад_id_sklad_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Склад_id_sklad_seq" OWNED BY "Склад".id_sklad;

CREATE TABLE "Сырьё" (
    id_material integer NOT NULL,
    "наименование" character varying(150) NOT NULL,
    "единица_измерения" character varying(20) NOT NULL,
    "описание" text,
    "минимальный_остаток" numeric(12,3) DEFAULT 0,
    "дата_создания" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

CREATE SEQUENCE "Сырьё_id_material_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE "Сырьё_id_material_seq" OWNED BY "Сырьё".id_material;

ALTER TABLE ONLY "Остаток" ALTER COLUMN id_ostatok SET DEFAULT nextval('"Остаток_id_ostatok_seq"'::regclass);

ALTER TABLE ONLY "Перемещение" ALTER COLUMN id_peremeshenie SET DEFAULT nextval('"Перемещение_id_peremeshenie_seq"'::regclass);

ALTER TABLE ONLY "Пользователь" ALTER COLUMN id_user SET DEFAULT nextval('"Пользователь_id_user_seq"'::regclass);

ALTER TABLE ONLY "Поставщик" ALTER COLUMN id_postavshik SET DEFAULT nextval('"Поставщик_id_postavshik_seq"'::regclass);

ALTER TABLE ONLY "Приход" ALTER COLUMN id_prihod SET DEFAULT nextval('"Приход_id_prihod_seq"'::regclass);

ALTER TABLE ONLY "Расход" ALTER COLUMN id_rashod SET DEFAULT nextval('"Расход_id_rashod_seq"'::regclass);

ALTER TABLE ONLY "Склад" ALTER COLUMN id_sklad SET DEFAULT nextval('"Склад_id_sklad_seq"'::regclass);

ALTER TABLE ONLY "Сырьё" ALTER COLUMN id_material SET DEFAULT nextval('"Сырьё_id_material_seq"'::regclass);
