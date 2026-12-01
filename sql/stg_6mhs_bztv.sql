-- Archivo: sql/stg_6mhs_bztv.sql
-- Staging de 6mhs_bztv
-- Origen: bruto.6mhs_bztv, cargado tal como llegó de la API (todo es texto).
-- T1: valor_comparendo pasa de texto a float (ej.: "5370660" -> 5370660.0).
-- T2: tipo_comparendo que tenga NO REGISTRA pasa a NULL (ej.: "NO REGISTRA" -> NULL).
CREATE OR REPLACE VIEW staging.stg_6mhs_bztv AS
SELECT
  socrata_id AS id_fila,
  socrata_creado,
  socrata_actualizado,
  socrata_version,
  fecha_comparendo,
  CASE WHEN TRIM(tipo_comparendo) = 'NO REGISTRA' THEN NULL ELSE tipo_comparendo END AS tipo_comparendo, -- T2
  tipo_veh_culo,
  estado_comparendo,
  SAFE_CAST(valor_comparendo AS FLOAT64) AS valor_comparendo, -- T1
  punto_atenci_n,
  c_digo_infracci_n,
  descripci_n_infracci_n,
  archivo_origen
FROM `bruto.6mhs_bztv`;