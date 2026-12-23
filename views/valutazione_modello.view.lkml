view: valutazione_modello {
  label: "Qualità del modello"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ml_valutazione` ;;

  dimension: suddivisione {
    primary_key: yes
    type: string
    label: "Suddivisione"
    description: "Prova di verifica del modello, oppure Totale"
    sql: ${TABLE}.suddivisione ;;
  }

  measure: errore {
    type: max
    label: "Errore medio del modello"
    description: "Differenza media tra vendite al mq previste e reali, su negozi mai visti dal modello"
    sql: ${TABLE}.errore_medio_pct ;;
    value_format: "0.0%"
  }

  measure: errore_base {
    type: max
    label: "Errore usando solo il formato"
    description: "Errore che si farebbe conoscendo solo il formato del negozio"
    sql: ${TABLE}.errore_solo_formato_pct ;;
    value_format: "0.0%"
  }

  measure: spiegata {
    type: max
    label: "Differenze spiegate dal modello"
    description: "Quota delle differenze tra negozi dello stesso formato spiegata da zona, area e superficie. Sinonimi: R quadro"
    sql: ${TABLE}.varianza_spiegata_oltre_formato ;;
    value_format: "0%"
  }

  measure: negozi_valutati {
    type: max
    label: "Negozi valutati"
    description: "Negozi usati nella verifica"
    sql: ${TABLE}.negozi ;;
    value_format: "#,##0"
  }
}
