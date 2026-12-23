view: andamento_previsto {
  label: "Andamento e previsione"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.mart_andamento_previsto` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',CAST(${TABLE}.mese AS STRING),'|',${TABLE}.tipo) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension_group: mese {
    type: time
    label: "Mese"
    description: "Mese dei ricavi"
    timeframes: [raw, month, year]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.mese ;;
  }

  dimension: tipo {
    type: string
    label: "Reale o previsto"
    description: "Reale fino a novembre 2026, previsto da dicembre 2026 a febbraio 2027"
    sql: ${TABLE}.tipo ;;
  }

  measure: ricavi {
    type: sum
    label: "Ricavi mensili"
    description: "Ricavi reali o previsti. Sinonimi: previsione, forecast"
    sql: ${TABLE}.ricavi ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }
}
