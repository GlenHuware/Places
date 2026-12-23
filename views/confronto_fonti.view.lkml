# Places contro Overture: percentuali nazionali, solo aggregati
view: confronto_fonti {
  label: "Copertura delle fonti"
  # NON aggiungere persistenza (PDT): i dati Places non si possono salvare
  derived_table: {
    sql:
WITH p AS (
      SELECT WITH AGGREGATION_THRESHOLD
        COUNTIF(rating IS NOT NULL) / COUNT(*) AS rating,
        COUNTIF(ARRAY_LENGTH(regular_opening_hours.monday) > 0 OR ARRAY_LENGTH(regular_opening_hours.saturday) > 0) / COUNT(*) AS orari,
        COUNTIF(wheelchair_accessible_entrance IS NOT NULL) / COUNT(*) AS accessibilita,
        COUNTIF(accepts_nfc IS NOT NULL) / COUNT(*) AS pagamenti
      FROM `hw-test-placeinsight.places_insights___it.places`
      WHERE business_status = 'OPERATIONAL' AND 'electronics_store' IN UNNEST(types)
    ),
    o AS (
      SELECT COUNTIF(brand.names.primary IS NOT NULL) / COUNT(*) AS marchio, COUNTIF(ARRAY_LENGTH(phones.list) > 0) / COUNT(*) AS telefono
      FROM `bigquery-public-data.overture_maps.place`
      WHERE addresses.list[SAFE_OFFSET(0)].element.country = 'IT' AND basic_category = 'electronics_store'
        AND confidence >= 0.6 AND IFNULL(operating_status, 'open') = 'open'
    )
    SELECT 1 AS ordine, 'Rating e recensioni' AS voce, p.rating AS places, 0.0 AS overture FROM p
    UNION ALL SELECT 2, 'Orari di apertura', p.orari, 0.0 FROM p
    UNION ALL SELECT 3, 'Accessibilità', p.accessibilita, 0.0 FROM p
    UNION ALL SELECT 4, 'Pagamento contactless', p.pagamenti, 0.0 FROM p
    UNION ALL SELECT 5, 'Marchio dell\'insegna', 0.0, o.marchio FROM o
    UNION ALL SELECT 6, 'Telefono', 0.0, o.telefono FROM o ;;
  }

  dimension: voce {
    primary_key: yes
    type: string
    label: "Informazione"
    description: "Che cosa si confronta tra le due fonti"
    sql: ${TABLE}.voce ;;
    order_by_field: ordine
  }

  dimension: ordine {
    hidden: yes
    type: number
    label: "Ordine"
    description: "Ordine di visualizzazione"
    sql: ${TABLE}.ordine ;;
  }

  measure: quota_places {
    type: max
    label: "Places Insights"
    description: "Quota dei negozi di elettronica in Italia con questa informazione"
    sql: ${TABLE}.places ;;
    value_format: "0%"
  }

  measure: quota_overture {
    type: max
    label: "Overture Maps"
    description: "Quota dei negozi di elettronica in Italia con questa informazione"
    sql: ${TABLE}.overture ;;
    value_format: "0%"
  }
}
