-- Archivo: sql/controles_stg.sql
-- Controles de calidad para bruto.6mhs_bztv y staging.stg_6mhs_bztv

SELECT '01 filas en bruto' AS control, COUNT(*) AS valor
FROM `bruto.6mhs_bztv`

UNION ALL
SELECT '02 filas en staging', COUNT(*)
FROM `staging.stg_6mhs_bztv`

UNION ALL
SELECT '03 T1: valor_comparendo ya vacios antes', COUNTIF(valor_comparendo IS NULL OR TRIM(valor_comparendo) = '')
FROM `bruto.6mhs_bztv`

UNION ALL
SELECT '04 T1: valor_comparendo con texto que no convirtio', COUNTIF(
  valor_comparendo IS NOT NULL
  AND TRIM(valor_comparendo) <> ''
  AND SAFE_CAST(valor_comparendo AS FLOAT64) IS NULL
)
FROM `bruto.6mhs_bztv`

UNION ALL
SELECT '05 T1: valor_comparendo validos despues', COUNTIF(valor_comparendo IS NOT NULL)
FROM `staging.stg_6mhs_bztv`

UNION ALL
SELECT '06 T2: valores distintos tipo_comparendo antes', COUNT(DISTINCT tipo_comparendo)
FROM `bruto.6mhs_bztv`

UNION ALL
SELECT '07 T2: valores distintos tipo_comparendo despues', COUNT(DISTINCT tipo_comparendo)
FROM `staging.stg_6mhs_bztv`

ORDER BY control;