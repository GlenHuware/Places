view: zone_apertura {
  label: "Zona candidata"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ml_zone_apertura` ;;

  dimension: cap {
    primary_key: yes
    type: string
    label: "CAP"
    description: "Codice di avviamento postale della zona candidata"
    sql: ${TABLE}.cap ;;
  }

  dimension: comune {
    type: string
    label: "Comune"
    description: "Comune prevalente del CAP. Sinonimi: città"
    sql: ${TABLE}.comune ;;
  }

  dimension: zona {
    type: string
    label: "Zona"
    description: "Comune e CAP"
    sql: CONCAT(${TABLE}.comune,' (',${TABLE}.cap,')') ;;
  }

  dimension: regione {
    type: string
    label: "Regione"
    description: "Regione della zona"
    sql: ${TABLE}.regione ;;
  }

  dimension: area {
    type: string
    label: "Area"
    description: "Nord, Centro, Sud e Isole"
    sql: ${TABLE}.area ;;
  }

  dimension: formato_consigliato {
    type: string
    label: "Formato consigliato"
    description: "Formato con il contesto più simile a quello della zona"
    sql: ${TABLE}.formato_consigliato ;;
  }

  dimension: posizione_mappa {
    type: location
    label: "Posizione"
    description: "Punto medio del CAP"
    sql_latitude: ${TABLE}.lat ;;
    sql_longitude: ${TABLE}.lon ;;
  }

  dimension: km_negozio_vicino {
    type: number
    label: "Km dal negozio più vicino"
    description: "Distanza dal negozio Voltaria più vicino"
    sql: ${TABLE}.km_negozio_vicino ;;
    value_format: "#,##0.0"
  }

  dimension: scoperta {
    type: yesno
    label: "Zona scoperta"
    description: "Nessun negozio Voltaria entro 10 km"
    sql: ${TABLE}.km_negozio_vicino >= 10 ;;
  }

  measure: numero_zone {
    type: count
    label: "Numero zone"
    description: "Quante zone candidate"
    value_format: "#,##0"
  }

  measure: punteggio {
    type: average
    label: "Punteggio"
    description: "Vendite attese rispetto alla media del formato (100 = media), ridotte se c'è già un negozio Voltaria vicino. Sinonimi: attrattività"
    sql: ${TABLE}.punteggio ;;
    value_format: "#,##0.0"
  }

  measure: vendite_mq_attese {
    type: average
    label: "Vendite al mq attese"
    description: "Vendite annue al metro quadro previste dal modello"
    sql: ${TABLE}.vendite_mq_attese ;;
    value_format: "\"€ \"#,##0"
  }

  measure: concorrenti {
    type: average
    label: "Concorrenti entro 1 km (Overture)"
    description: "Media"
    sql: ${TABLE}.concorrenti_1km ;;
    value_format: "#,##0.0"
  }

  measure: complementari {
    type: average
    label: "Complementari entro 1 km (Overture)"
    description: "Media"
    sql: ${TABLE}.complementari_1km ;;
    value_format: "#,##0.0"
  }

  measure: ricavi_online {
    type: sum
    label: "Ricavi online 12 mesi"
    description: "Ordini online già arrivati dalla zona, in euro"
    sql: ${TABLE}.ricavi_online_12m ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: distanza {
    type: average
    label: "Km dal negozio più vicino (media)"
    description: "Distanza dal negozio Voltaria più vicino"
    sql: ${TABLE}.km_negozio_vicino ;;
    value_format: "#,##0.0"
  }
}
