# Places Insights dal vivo: controllo delle zone candidate
view: places_zone {
  label: "Verifica Places della zona"
  # NON aggiungere persistenza (PDT): i dati Places non si possono salvare
  derived_table: {
    sql:
SELECT WITH AGGREGATION_THRESHOLD
      z.cap,
      COUNT(*) AS luoghi,
      COUNTIF('electronics_store' IN UNNEST(p.types)) AS concorrenti,
      AVG(p.rating) AS rating_medio
    FROM `hw-test-placeinsight.places_insights___it.places` p
    JOIN `hw-bi-glen-sandbox.demo_retail.ml_zone_apertura` z ON ST_DWITHIN(p.point, z.centro, 1000)
    WHERE p.business_status = 'OPERATIONAL'
    GROUP BY z.cap ;;
  }

  dimension: cap {
    primary_key: yes
    hidden: yes
    type: string
    label: "CAP"
    description: "Codice di avviamento postale"
    sql: ${TABLE}.cap ;;
  }

  measure: pl_concorrenti {
    type: average
    label: "Concorrenti (Places)"
    description: "Negozi di elettronica operativi entro 1 km"
    sql: ${TABLE}.concorrenti ;;
    value_format: "#,##0.0"
  }

  measure: pl_luoghi {
    type: average
    label: "Tutti i luoghi (Places)"
    description: "Luoghi operativi entro 1 km"
    sql: ${TABLE}.luoghi ;;
    value_format: "#,##0.0"
  }

  measure: pl_rating {
    type: average
    label: "Rating medio ristoranti e negozi (Places)"
    description: "Valutazione media dei luoghi entro 1 km"
    sql: ${TABLE}.rating_medio ;;
    value_format: "#,##0.00"
  }
}
