# Places Insights dal vivo: concorrenti entro 1 km, solo aggregati
view: places_concorrenza {
  label: "Concorrenti Places"
  # NON aggiungere persistenza (PDT): i dati Places non si possono salvare
  derived_table: {
    sql:
SELECT WITH AGGREGATION_THRESHOLD
      n.id_negozio,
      COUNT(*) AS concorrenti,
      AVG(p.rating) AS rating_medio,
      COUNTIF(p.rating IS NOT NULL) AS con_rating,
      COUNTIF(p.rating >= 4.5) AS concorrenti_rating_alto,
      AVG(p.user_rating_count) AS recensioni_medie,
      COUNTIF(ARRAY_LENGTH(p.regular_opening_hours.monday) > 0 OR ARRAY_LENGTH(p.regular_opening_hours.saturday) > 0) AS con_orari,
      COUNTIF(ARRAY_LENGTH(p.regular_opening_hours.sunday) > 0) AS aperti_domenica,
      COUNTIF(p.free_parking_lot OR p.free_street_parking OR p.free_garage_parking) AS con_parcheggio_gratuito
    FROM `hw-test-placeinsight.places_insights___it.places` p
    JOIN `hw-bi-glen-sandbox.demo_retail.dim_negozi` n ON ST_DWITHIN(p.point, n.posizione, 1000)
    WHERE p.business_status = 'OPERATIONAL' AND 'electronics_store' IN UNNEST(p.types)
    GROUP BY n.id_negozio ;;
  }

  dimension: id_negozio {
    primary_key: yes
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: presente {
    type: yesno
    label: "Dato disponibile"
    description: "No se i concorrenti sono zero o sotto la soglia minima di Places"
    sql: ${TABLE}.id_negozio IS NOT NULL ;;
  }

  measure: concorrenti {
    type: average
    label: "Concorrenti (Places)"
    description: "Negozi di elettronica operativi entro 1 km, media per negozio. Vuoto = zero o sotto la soglia di Places"
    sql: ${TABLE}.concorrenti ;;
    value_format: "#,##0.0"
  }

  measure: rating_concorrenti {
    type: average
    label: "Rating dei concorrenti"
    description: "Valutazione media Google dei concorrenti entro 1 km"
    sql: ${TABLE}.rating_medio ;;
    value_format: "#,##0.00"
  }

  measure: recensioni_concorrenti {
    type: average
    label: "Recensioni medie dei concorrenti"
    description: "Numero medio di recensioni per concorrente"
    sql: ${TABLE}.recensioni_medie ;;
    value_format: "#,##0"
  }

  measure: tot_concorrenti {
    hidden: yes
    type: sum
    label: "Totale concorrenti"
    description: "Somma tecnica"
    sql: ${TABLE}.concorrenti ;;
    value_format: "#,##0"
  }

  measure: tot_orari {
    hidden: yes
    type: sum
    label: "Con orari"
    description: "Somma tecnica"
    sql: ${TABLE}.con_orari ;;
    value_format: "#,##0"
  }

  measure: tot_domenica {
    hidden: yes
    type: sum
    label: "Aperti la domenica"
    description: "Somma tecnica"
    sql: ${TABLE}.aperti_domenica ;;
    value_format: "#,##0"
  }

  measure: tot_parcheggio {
    hidden: yes
    type: sum
    label: "Con parcheggio"
    description: "Somma tecnica"
    sql: ${TABLE}.con_parcheggio_gratuito ;;
    value_format: "#,##0"
  }

  measure: tot_alto {
    hidden: yes
    type: sum
    label: "Rating alto"
    description: "Somma tecnica"
    sql: ${TABLE}.concorrenti_rating_alto ;;
    value_format: "#,##0"
  }

  measure: tot_rating {
    hidden: yes
    type: sum
    label: "Con rating"
    description: "Somma tecnica"
    sql: ${TABLE}.con_rating ;;
    value_format: "#,##0"
  }

  measure: quota_domenica {
    type: number
    label: "Concorrenti aperti la domenica"
    description: "Quota sui concorrenti con orari pubblicati"
    sql: SAFE_DIVIDE(${tot_domenica}, ${tot_orari}) ;;
    value_format: "0.0%"
  }

  measure: quota_parcheggio {
    type: number
    label: "Concorrenti con parcheggio gratuito dichiarato"
    description: "Quota su tutti i concorrenti. Pochi luoghi dichiarano il parcheggio: è un valore minimo"
    sql: SAFE_DIVIDE(${tot_parcheggio}, ${tot_concorrenti}) ;;
    value_format: "0.0%"
  }

  measure: quota_rating_alto {
    type: number
    label: "Concorrenti con rating da 4,5 in su"
    description: "Quota sui concorrenti con rating"
    sql: SAFE_DIVIDE(${tot_alto}, ${tot_rating}) ;;
    value_format: "0.0%"
  }
}
