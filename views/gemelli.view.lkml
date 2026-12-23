view: gemelli {
  label: "Negozi gemelli"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ml_gemelli` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',${TABLE}.id_gemello) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: id_gemello {
    hidden: yes
    type: string
    label: "Codice gemello"
    description: "Codice del negozio simile"
    sql: ${TABLE}.id_gemello ;;
  }

  dimension: posizione {
    type: number
    label: "Posizione"
    description: "1 = il più simile"
    sql: ${TABLE}.posizione ;;
  }

  measure: distanza {
    type: average
    label: "Distanza tra i profili"
    description: "Più è bassa, più i due negozi si somigliano per contesto e superficie"
    sql: ${TABLE}.distanza ;;
    value_format: "#,##0.00"
  }
}
