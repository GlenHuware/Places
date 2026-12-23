view: eventi_zona {
  label: "Eventi"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.dim_eventi_zona` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',CAST(${TABLE}.data AS STRING)) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: data {
    type: date
    label: "Data evento"
    description: "Giorno dell'evento (sintetico)"
    sql: ${TABLE}.data ;;
    datatype: date
    convert_tz: no
  }

  dimension: evento {
    type: string
    label: "Evento"
    description: "Evento inventato per la demo"
    sql: ${TABLE}.evento ;;
  }

  measure: numero_eventi {
    type: count
    label: "Numero eventi"
    description: "Quanti eventi"
    value_format: "#,##0"
  }
}
