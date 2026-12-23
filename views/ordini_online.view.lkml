view: ordini_online {
  label: "Ordini online"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.fact_ordini_online` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(CAST(${TABLE}.data AS STRING),'|',${TABLE}.cap) ;;
  }

  dimension: cap {
    hidden: yes
    type: string
    label: "CAP"
    description: "CAP di consegna"
    sql: ${TABLE}.cap ;;
  }

  dimension_group: data {
    type: time
    label: "Data ordine"
    description: "Giorno dell'ordine"
    timeframes: [raw, date, week, month, quarter, year]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.data ;;
  }

  measure: ordini {
    type: sum
    label: "Ordini online"
    description: "Numero di ordini online"
    sql: ${TABLE}.ordini ;;
    value_format: "#,##0"
  }

  measure: ricavi_online {
    type: sum
    label: "Ricavi online"
    description: "Ricavi degli ordini online in euro. Sinonimi: vendite online, e-commerce"
    sql: ${TABLE}.ricavi ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: ritiri {
    type: sum
    label: "Ritiri in negozio"
    description: "Ordini ritirati in negozio"
    sql: ${TABLE}.ordini_ritiro_negozio ;;
    value_format: "#,##0"
  }

  measure: quota_ritiro {
    type: number
    label: "Quota ritiro in negozio"
    description: "Ordini ritirati in negozio sul totale. Sinonimi: click and collect"
    sql: SAFE_DIVIDE(${ritiri}, ${ordini}) ;;
    value_format: "0.0%"
  }

  measure: ordini_ultimi_12m {
    type: sum
    label: "Ordini ultimi 12 mesi"
    description: "Da dicembre 2025 a novembre 2026"
    sql: IF(${TABLE}.data >= '2025-12-01', ${TABLE}.ordini, NULL) ;;
    value_format: "#,##0"
  }

  measure: ordini_12m_precedenti {
    type: sum
    label: "Ordini 12 mesi precedenti"
    description: "Da dicembre 2024 a novembre 2025"
    sql: IF(${TABLE}.data < '2025-12-01', ${TABLE}.ordini, NULL) ;;
    value_format: "#,##0"
  }

  measure: crescita_online {
    type: number
    label: "Crescita ordini online"
    description: "Variazione tra gli ultimi 12 mesi e i 12 precedenti. Non filtrare per data"
    sql: SAFE_DIVIDE(${ordini_ultimi_12m}, ${ordini_12m_precedenti}) - 1 ;;
    value_format: "0.0%"
  }

  measure: luoghi_giorno {
    hidden: yes
    type: sum
    label: "Luoghi per giorno"
    description: "Somma tecnica"
    sql: ${zone_online.luoghi_overture} ;;
    value_format: "#,##0"
  }

  measure: ordini_per_1000_luoghi {
    type: number
    label: "Ordini al giorno ogni 1.000 luoghi"
    description: "Ordini online giornalieri rapportati alla dimensione della zona (luoghi Overture): permette di confrontare zone diverse"
    sql: 1000 * SAFE_DIVIDE(${ordini}, ${luoghi_giorno}) ;;
    value_format: "#,##0.00"
  }
}
