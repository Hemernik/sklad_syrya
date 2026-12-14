-- 03. Первичные и внешние ключи, ограничения уникальности и CHECK
-- Выполнять после 02_insert_data.sql.

ALTER TABLE ONLY "Остаток"
    ADD CONSTRAINT uq_material_sklad UNIQUE (id_material, id_sklad);

ALTER TABLE ONLY "Остаток"
    ADD CONSTRAINT "Остаток_pkey" PRIMARY KEY (id_ostatok);

ALTER TABLE ONLY "Перемещение"
    ADD CONSTRAINT "Перемещение_pkey" PRIMARY KEY (id_peremeshenie);

ALTER TABLE ONLY "Пользователь"
    ADD CONSTRAINT "Пользователь_pkey" PRIMARY KEY (id_user);

ALTER TABLE ONLY "Пользователь"
    ADD CONSTRAINT "Пользователь_логин_key" UNIQUE ("логин");

ALTER TABLE ONLY "Поставщик"
    ADD CONSTRAINT "Поставщик_pkey" PRIMARY KEY (id_postavshik);

ALTER TABLE ONLY "Приход"
    ADD CONSTRAINT "Приход_pkey" PRIMARY KEY (id_prihod);

ALTER TABLE ONLY "Расход"
    ADD CONSTRAINT "Расход_pkey" PRIMARY KEY (id_rashod);

ALTER TABLE ONLY "Склад"
    ADD CONSTRAINT "Склад_pkey" PRIMARY KEY (id_sklad);

ALTER TABLE ONLY "Сырьё"
    ADD CONSTRAINT "Сырьё_pkey" PRIMARY KEY (id_material);

ALTER TABLE ONLY "Остаток"
    ADD CONSTRAINT "Остаток_id_material_fkey" FOREIGN KEY (id_material) REFERENCES "Сырьё"(id_material);

ALTER TABLE ONLY "Остаток"
    ADD CONSTRAINT "Остаток_id_sklad_fkey" FOREIGN KEY (id_sklad) REFERENCES "Склад"(id_sklad);

ALTER TABLE ONLY "Перемещение"
    ADD CONSTRAINT "Перемещение_id_material_fkey" FOREIGN KEY (id_material) REFERENCES "Сырьё"(id_material);

ALTER TABLE ONLY "Перемещение"
    ADD CONSTRAINT "Перемещение_id_sklad_kuda_fkey" FOREIGN KEY (id_sklad_kuda) REFERENCES "Склад"(id_sklad);

ALTER TABLE ONLY "Перемещение"
    ADD CONSTRAINT "Перемещение_id_sklad_otkuda_fkey" FOREIGN KEY (id_sklad_otkuda) REFERENCES "Склад"(id_sklad);

ALTER TABLE ONLY "Перемещение"
    ADD CONSTRAINT "Перемещение_id_user_fkey" FOREIGN KEY (id_user) REFERENCES "Пользователь"(id_user);

ALTER TABLE ONLY "Приход"
    ADD CONSTRAINT "Приход_id_material_fkey" FOREIGN KEY (id_material) REFERENCES "Сырьё"(id_material);

ALTER TABLE ONLY "Приход"
    ADD CONSTRAINT "Приход_id_postavshik_fkey" FOREIGN KEY (id_postavshik) REFERENCES "Поставщик"(id_postavshik);

ALTER TABLE ONLY "Приход"
    ADD CONSTRAINT "Приход_id_sklad_fkey" FOREIGN KEY (id_sklad) REFERENCES "Склад"(id_sklad);

ALTER TABLE ONLY "Приход"
    ADD CONSTRAINT "Приход_id_user_fkey" FOREIGN KEY (id_user) REFERENCES "Пользователь"(id_user);

ALTER TABLE ONLY "Расход"
    ADD CONSTRAINT "Расход_id_material_fkey" FOREIGN KEY (id_material) REFERENCES "Сырьё"(id_material);

ALTER TABLE ONLY "Расход"
    ADD CONSTRAINT "Расход_id_sklad_fkey" FOREIGN KEY (id_sklad) REFERENCES "Склад"(id_sklad);

ALTER TABLE ONLY "Расход"
    ADD CONSTRAINT "Расход_id_user_fkey" FOREIGN KEY (id_user) REFERENCES "Пользователь"(id_user);
