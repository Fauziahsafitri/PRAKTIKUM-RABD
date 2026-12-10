
select 
(select count(*) from branch )as total_cabang,
(select count (*) from property_for_rent ) as total_property,
(select count (*) from lease) as total_transaksi;

 analyze branch;
 analyze property_for_rent;
 analyze lease;
 
 explain (analyze, buffers, verbose)
 select* 
 from v_rekap_cabang
 where city = 'London';
 
 explain (analyze, BUffers)
 select *
 from lease
 where property_no = 'P0005';
 
 select 
 tablename,
 indexname,
 indexdef from pg_indexes
 where schemaname='public'
 order by tablename, indexname;
 
 create index if not exists idx_lease_property_no
 on lease(property_no);
 
 analyze lease;
 

EXPLAIN (ANALYZE, BUFFERS) 
SELECT * 
FROM lease 
WHERE property_no='P0005';

CREATE INDEX IF NOT EXISTS 
idx_property_branch_type 
ON property_for_rent(branch_no,type); 
ANALYZE property_for_rent;
7. 
explain (analyze, buffers, verbose)
select
 b.branch_no,
 b.city,
 p.type,
 count(l.lease_no)as total_transaksi,
 sum(l.rent_paid) as total_pendapatan
 from branch b
 join property_for_rent p
  on p.branch_no =b.branch_no
 join lease l
  on l.property_no =p.property_no
 where b.city ='London'
 group by 
 b.branch_no,
 b.city,
 p.type;


explain (analyze, buffers, verbose)
select*
from v_rekap_cabang
where city='London';

8.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE) 
SELECT 
b.branch_no, 
b.city, 
p.type, 
COUNT(l.lease_no) AS total_transaksi, 
SUM(l.rent_paid) AS total_pendapatan 
FROM branch b 
JOIN property_for_rent p 
ON p.branch_no = b.branch_no 
JOIN lease l 
ON l.property_no = p.property_no 
WHERE b.city = 'London' 
GROUP BY 
b.branch_no, 
b.city, 
p.type; 

9. 
EXPLAIN (ANALYZE, BUFFERS, VERBOSE) 
SELECT 
b.branch_no, 
b.city, 
p.type, 
SUM(x.total_transaksi) AS total_transaksi, 
SUM(x.total_pendapatan) AS total_pendapatan 
FROM branch b 
JOIN property_for_rent p 
ON p.branch_no = b.branch_no 
JOIN ( 
SELECT 
property_no, 
COUNT(*) AS total_transaksi, 
SUM(rent_paid) AS total_pendapatan 
FROM lease 
GROUP BY property_no 
) x 
ON x.property_no = p.property_no 
WHERE b.city = 'London' 
GROUP BY 
b.branch_no, 
b.city, 
p.type; 

EXPLAIN (ANALYZE, BUFFERS, VERBOSE) 
SELECT * 
FROM mv_rekap_cabang 
WHERE city = 'London'; 

INSERT INTO lease 
(property_no,payment_method,rent_paid,rent_start,rent_finish) 
VALUES 
('P0005','Transfer',888888, 
CURRENT_DATE, 
CURRENT_DATE + 365); 

SELECT * 
FROM v_rekap_cabang 
WHERE city = 'London';

SELECT * 
FROM mv_rekap_cabang 

REFRESH MATERIALIZED VIEW mv_rekap_cabang;
WHERE city = 'London'; 

 select *
 from mv_rekap_cabang 
 where city ='London';

SELECT * 
FROM v_rekap_cabang 
WHERE city = 'London' 
ORDER BY branch_no, type;

SELECT * 
FROM mv_rekap_cabang 
WHERE city = 'London' 
ORDER BY branch_no, type; 

EXPLAIN (ANALYZE, BUFFERS) 
SELECT * 
FROM v_rekap_cabang 
WHERE city = 'London'; 

EXPLAIN (ANALYZE, BUFFERS) 
SELECT * 
FROM v_rekap_cabang 
WHERE city = 'London';


SELECT table_name, table_type 
FROM information_schema.tables 
WHERE table_schema = 'public';

SELECT matviewname 
FROM pg_matviews 
WHERE schemaname = 'public';

ANALYZE;


SELECT pg_get_viewdef('v_laporan_penjualan_kategori', true);

SELECT * FROM v_laporan_penjualan_kategori LIMIT 10;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT * 
FROM v_laporan_penjualan_kategori
WHERE kategori = 'Laptop';

REFRESH MATERIALIZED VIEW mv_laporan_penjualan_kategori;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT * 
FROM mv_laporan_penjualan_kategori
WHERE kategori = 'Laptop';

SELECT * FROM v_laporan_penjualan_kategori WHERE kategori = 'Laptop' ORDER BY 1;
SELECT * FROM mv_laporan_penjualan_kategori WHERE kategori = 'Laptop' ORDER BY 1;