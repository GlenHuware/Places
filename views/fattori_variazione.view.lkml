view: fattori_variazione {
  label: "Cosa spiega la variazione"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ml_fattori_variazione` ;;

  dimension: segmento {
    type: string
    label: "Segmento"
    description: "Combinazione di formato, regione, negozio o categoria"
    sql: REPLACE(REPLACE(REPLACE(REPLACE(${TABLE}.segmento,'formato=',''),'regione=',''),'negozio=',''),'categoria=','') ;;
  }

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: ${TABLE}.segmento ;;
  }

  dimension: livelli {
    type: number
    label: "Livelli"
    description: "Quante dimensioni descrivono il segmento"
    sql: ${TABLE}.livelli ;;
  }

  dimension: totale {
    type: yesno
    label: "Totale rete"
    description: "Riga del totale"
    sql: ${TABLE}.segmento = 'all' ;;
  }

  measure: differenza {
    type: sum
    label: "Differenza ricavi"
    description: "Ricavi degli ultimi 12 mesi meno i 12 precedenti"
    sql: ${TABLE}.differenza ;;
    value_format: "#,##0,\"k €\""
  }

  measure: inattesa {
    type: sum
    label: "Differenza inattesa"
    description: "Quanto il segmento si discosta dall'andamento del resto della rete"
    sql: ${TABLE}.differenza_inattesa ;;
    value_format: "#,##0,\"k €\""
  }

  measure: variazione {
    type: max
    label: "Variazione"
    description: "Variazione percentuale"
    sql: ${TABLE}.variazione_pct ;;
    value_format: "+0.0%;-0.0%;0.0%"
  }

  measure: inattesa_assoluta {
    type: sum
    label: "Differenza inattesa (assoluta)"
    description: "Per ordinare i segmenti"
    sql: ABS(${TABLE}.differenza_inattesa) ;;
    value_format: "#,##0,\"k €\""
  }
}
