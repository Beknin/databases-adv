do $$
  begin
  
  begin
    drop table if exists fact_sales cascade;
    drop sequence if exists seq_fact_sales cascade;
    drop table if exists fact_personnel cascade;
    drop sequence if exists seq_fact_personnel cascade;
  end;
  
  begin
    create sequence seq_fact_sales;
    comment on sequence seq_fact_sales is 'Последовательность для таблицы fact_sales';
    
    create table fact_sales
    (
    id bigint primary key default nextval('public.seq_fact_sales'),
    time_id int not null,
    company_id bigint,
    storage_id bigint not null,
    product_id bigint not null,
    range_id bigint not null,
    quantity numeric(18,4) not null,
    amount numeric(18,2) not null,
    checks_count int not null
    );
    
    comment on table fact_sales is 'Факт: продажи';
    comment on column public.fact_sales.id is 'Внутренний код';
    comment on column public.fact_sales.time_id is 'Код временной отметки (ГГГГММДД)';
    comment on column public.fact_sales.company_id is 'Код организации';
    comment on column public.fact_sales.storage_id is 'Код склада';
    comment on column public.fact_sales.product_id is 'Код продукции';
    comment on column public.fact_sales.range_id is 'Код единицы измерения';
    comment on column public.fact_sales.quantity is 'Количество';
    comment on column public.fact_sales.amount is 'Сумма';
    comment on column public.fact_sales.checks_count is 'Количество чеков';
  end;
  
  begin
    create sequence seq_fact_personnel;
    comment on sequence seq_fact_personnel is 'Последовательность для таблицы fact_personnel';
    
    create table fact_personnel
    (
    id bigint primary key default nextval('public.seq_fact_personnel'),
    time_id int not null,
    person_id bigint not null,
    worked_hours numeric(18,2) not null,
    salary numeric(18,2)
    );
    
    comment on table fact_personnel is 'Факт: персонал (рабочие смены)';
    comment on column public.fact_personnel.id is 'Внутренний код';
    comment on column public.fact_personnel.time_id is 'Код временной отметки (ГГГГММДД)';
    comment on column public.fact_personnel.person_id is 'Код сотрудника';
    comment on column public.fact_personnel.worked_hours is 'Отработано часов за месяц';
    comment on column public.fact_personnel.salary is 'Зарплата за месяц';
  end;
  
  begin
    alter table fact_sales add constraint fk_fact_sales_time foreign key (time_id) references dim_time(time_id);
    alter table fact_sales add constraint fk_fact_sales_storage foreign key (storage_id) references dim_storages(external_id);
    alter table fact_sales add constraint fk_fact_sales_product foreign key (product_id) references dim_products(external_id);
    alter table fact_sales add constraint fk_fact_sales_range foreign key (range_id) references dim_ranges(external_id);
    alter table fact_personnel add constraint fk_fact_personnel_time foreign key (time_id) references dim_time(time_id);
    alter table fact_personnel add constraint fk_fact_personnel_person foreign key (person_id) references dim_personnel(external_id);
  end;

end $$;
