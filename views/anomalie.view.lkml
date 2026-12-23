view: anomalie {
  label: "Anomalie"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ml_anomalie` ;;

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

  dimension_group: data {
    type: time
    label: "Data"
    description: "Giorno controllato, da settembre a novembre 2026"
    timeframes: [raw, date, month]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.data ;;
  }

  dimension: anomalia {
    type: yesno
    label: "Anomalia"
    description: "Giorno fuori norma rispetto agli altri negozi dello stesso formato"
    sql: ${TABLE}.anomalia ;;
  }

  dimension: tipo {
    type: string
    label: "Tipo di anomalia"
    description: "Vendite troppo basse o troppo alte"
    sql: IF(${TABLE}.indice < ${TABLE}.minimo_atteso, 'Troppo basse', 'Troppo alte') ;;
  }

  measure: giorni_anomali {
    type: count
    label: "Giorni anomali"
    description: "Numero di giorni fuori norma"
    filters: [anomalia: "yes"]
    value_format: "#,##0"
  }

  measure: indice {
    type: average
    label: "Vendite contro altri negozi"
    description: "Vendite del giorno, 100 = media dei negozi dello stesso formato"
    sql: ${TABLE}.indice ;;
    value_format: "#,##0"
  }

  measure: minimo {
    type: average
    label: "Minimo atteso"
    description: "Limite basso dell'intervallo normale"
    sql: ${TABLE}.minimo_atteso ;;
    value_format: "#,##0"
  }

  measure: massimo {
    type: average
    label: "Massimo atteso"
    description: "Limite alto dell'intervallo normale"
    sql: ${TABLE}.massimo_atteso ;;
    value_format: "#,##0"
  }
}
