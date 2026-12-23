# Places Insights dal vivo: solo aggregati
view: places_contesto {
  label: "Contesto Places"
  # NON aggiungere persistenza (PDT): i dati Places non si possono salvare
  derived_table: {
    sql:
SELECT WITH AGGREGATION_THRESHOLD
      n.id_negozio,
      r AS raggio_m,
      COUNT(*) AS luoghi,
      COUNTIF('electronics_store' IN UNNEST(p.types)) AS concorrenti,
      COUNTIF('clothing_store' IN UNNEST(p.types) OR 'shoe_store' IN UNNEST(p.types) OR 'sporting_goods_store' IN UNNEST(p.types) OR 'department_store' IN UNNEST(p.types) OR 'book_store' IN UNNEST(p.types)) AS complementari,
      COUNTIF('restaurant' IN UNNEST(p.types)) AS ristoranti,
      COUNTIF('parking' IN UNNEST(p.types)) AS parcheggi,
      AVG(p.rating) AS rating_medio
    FROM `hw-test-placeinsight.places_insights___it.places` p
    JOIN `hw-bi-glen-sandbox.demo_retail.dim_negozi` n ON ST_DWITHIN(p.point, n.posizione, 3000)
    JOIN UNNEST([500, 1000, 3000]) r ON ST_DWITHIN(p.point, n.posizione, r)
    WHERE p.business_status = 'OPERATIONAL'
    GROUP BY n.id_negozio, raggio_m ;;
  }

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',CAST(${TABLE}.raggio_m AS STRING)) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: raggio_m {
    hidden: yes
    type: number
    label: "Raggio"
    description: "Metri"
    sql: ${TABLE}.raggio_m ;;
  }

  measure: pl_concorrenti {
    type: average
    label: "Concorrenti (Places)"
    description: "Concorrenti nel raggio scelto, media per negozio. Fonte Places Insights"
    sql: ${TABLE}.concorrenti ;;
    value_format: "#,##0.0"
  }

  measure: pl_complementari {
    type: average
    label: "Complementari (Places)"
    description: "Complementari nel raggio scelto, media per negozio. Fonte Places Insights"
    sql: ${TABLE}.complementari ;;
    value_format: "#,##0.0"
  }

  measure: pl_ristoranti {
    type: average
    label: "Ristoranti (Places)"
    description: "Ristoranti nel raggio scelto, media per negozio. Fonte Places Insights"
    sql: ${TABLE}.ristoranti ;;
    value_format: "#,##0.0"
  }

  measure: pl_parcheggi {
    type: average
    label: "Parcheggi (Places)"
    description: "Parcheggi nel raggio scelto, media per negozio. Fonte Places Insights"
    sql: ${TABLE}.parcheggi ;;
    value_format: "#,##0.0"
  }

  measure: pl_luoghi {
    type: average
    label: "Tutti i luoghi (Places)"
    description: "Tutti i luoghi nel raggio scelto, media per negozio. Fonte Places Insights"
    sql: ${TABLE}.luoghi ;;
    value_format: "#,##0.0"
  }

  measure: pl_rating_medio {
    type: average
    label: "Rating medio (Places)"
    description: "Rating medio nel raggio scelto, media per negozio. Fonte Places Insights"
    sql: ${TABLE}.rating_medio ;;
    value_format: "#,##0.00"
  }
}
