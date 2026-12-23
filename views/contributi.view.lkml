view: contributi {
  label: "Fattori della zona"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ml_contributi` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',${TABLE}.fattore) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: fattore {
    type: string
    label: "Fattore"
    description: "Concorrenti vicini, negozi complementari, superficie, area geografica, parcheggio"
    sql: ${TABLE}.fattore ;;
  }

  measure: contributo {
    type: average
    label: "Effetto sulle vendite attese"
    description: "Di quanto il fattore sposta le vendite al mq attese rispetto alla media del formato (valore approssimato). Positivo = aiuta"
    sql: ${TABLE}.contributo ;;
    value_format: "+0.0%;-0.0%;0.0%"
  }

  measure: peso_medio {
    type: average
    label: "Peso del fattore"
    description: "Effetto medio, in più o in meno, sulle vendite attese dei negozi. Sinonimi: importanza"
    sql: ABS(${TABLE}.contributo) ;;
    value_format: "0.0%"
  }
}
