do $$
	begin
		begin
		
			drop table if exists fact_purchases;
			drop sequence if exists seq_fact_purchases;
			
		end;

		begin
		
			create sequence seq_fact_purchases;
			create table fact_purchases(
				id bigint primary key default nextval('public.seq_fact_purchases'),
				product_id int not null,
				size_id int not null,
				category_id int not null,
				vendor_id int not null,
				quantity numeric not null,
				amount numeric not null,
				date_add timestamp default now(),
				time_code int not null
			);
			
			comment on table fact_purchases is 'Таблица фактов для учета закупки';
			comment on column fact_purchases.id is 'Код';
			comment on column fact_purchases.product_id is 'Код номенклатуры';
			comment on column fact_purchases.size_id is 'Код единицы измерения';
			comment on column fact_purchases.category_id is 'Код группы номенклатуры';
			comment on column fact_purchases.vendor_id is 'Код поставщика';
			comment on column fact_purchases.quantity is 'Количество';
			comment on column fact_purchases.amount is 'Сумма';
			comment on column fact_purchases.date_add is 'Дата вставки';
			comment on column fact_purchases.time_code is 'Код временного отрезка';
			
		end;

		begin

			alter table fact_purchases add constraint fk_purchase_fact_product
				foreign key (product_id) references products(id);
				
			alter table fact_purchases add constraint fk_purchase_fact_size
				foreign key (size_id) references dim_ranges(id);
				
			alter table fact_purchases add constraint fk_purchase_fact_category
				foreign key (category_id) references categories(id);
				
			alter table fact_purchases add constraint fk_purchase_fact_vendor
				foreign key (vendor_id) references vendors(id);

			alter table fact_purchases add constraint fk_purchase_fact_time
				foreign key (time_code) references dim_time(code);
				
		end;
	commit;
end $$;