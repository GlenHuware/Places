view: performance {
  label: "Vendite e obiettivi"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.fact_performance` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica della riga"
    sql: CONCAT(CAST(${TABLE}.data AS STRING),'|',${TABLE}.id_negozio,'|',IFNULL(${TABLE}.id_categoria,'-'),'|',IF(${TABLE}.ingressi IS NOT NULL,'i',''),IF(${TABLE}.target IS NOT NULL,'t',''),IF(${TABLE}.mq_anno IS NOT NULL,'m','')) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: id_categoria {
    hidden: yes
    type: string
    label: "Codice categoria"
    description: "Codice della categoria, vuoto per ingressi, target e superficie"
    sql: ${TABLE}.id_categoria ;;
  }

  dimension_group: data {
    type: time
    label: "Data"
    description: "Giorno di vendita. Sinonimi: periodo, giorno, mese, anno"
    timeframes: [raw, date, week, month, quarter, year]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.data ;;
  }

  dimension: anno_demo {
    type: string
    label: "Anno di confronto"
    description: "Anno mobile di 12 mesi, da dicembre a novembre: precedente (dic 2024 - nov 2025) o ultimo (dic 2025 - nov 2026)"
    sql: IF(${TABLE}.data >= '2025-12-01', 'Ultimi 12 mesi', '12 mesi precedenti') ;;
  }

  dimension: mese_confronto {
    type: string
    label: "Mese (da dicembre a novembre)"
    description: "Mese per confrontare i due anni, ordinato da dicembre a novembre"
    sql: CONCAT(LPAD(CAST(MOD(EXTRACT(MONTH FROM ${TABLE}.data),12)+1 AS STRING),2,'0'),' ',['gen','feb','mar','apr','mag','giu','lug','ago','set','ott','nov','dic'][ORDINAL(EXTRACT(MONTH FROM ${TABLE}.data))]) ;;
  }

  dimension: in_promozione {
    type: yesno
    label: "In promozione"
    description: "Vendita di una categoria in promozione quel giorno"
    sql: ${TABLE}.in_promozione ;;
  }

  measure: ricavi {
    type: sum
    label: "Ricavi"
    description: "Ricavi netti dei negozi in euro. Sinonimi: vendite, fatturato, incasso"
    sql: ${TABLE}.ricavi ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: margine {
    type: sum
    label: "Margine"
    description: "Margine lordo in euro. Sinonimi: guadagno, profitto lordo"
    sql: ${TABLE}.margine ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: margine_pct {
    type: number
    label: "Margine %"
    description: "Margine lordo diviso ricavi"
    sql: SAFE_DIVIDE(${margine}, ${ricavi}) ;;
    value_format: "0.0%"
  }

  measure: pezzi {
    type: sum
    label: "Pezzi venduti"
    description: "Numero di articoli venduti. Sinonimi: unità, volumi"
    sql: ${TABLE}.pezzi ;;
    value_format: "#,##0"
  }

  measure: scontrini {
    type: sum
    label: "Scontrini"
    description: "Numero di acquisti. Sinonimi: transazioni, ricevute, ordini in negozio"
    sql: ${TABLE}.scontrini ;;
    value_format: "#,##0"
  }

  measure: scontrino_medio {
    type: number
    label: "Scontrino medio"
    description: "Ricavi divisi per numero di scontrini, in euro"
    sql: SAFE_DIVIDE(${ricavi}, ${scontrini}) ;;
    value_format: "\"€ \"#,##0"
  }

  measure: ingressi {
    type: sum
    label: "Ingressi"
    description: "Persone entrate in negozio (dato sintetico). Non disponibile per categoria. Sinonimi: visitatori, traffico"
    sql: ${TABLE}.ingressi ;;
    value_format: "#,##0"
  }

  measure: conversione {
    type: number
    label: "Conversione"
    description: "Scontrini divisi per ingressi. Non usare insieme alla categoria"
    sql: SAFE_DIVIDE(${scontrini}, ${ingressi}) ;;
    value_format: "0.0%"
  }

  measure: target {
    type: sum
    label: "Target ricavi"
    description: "Obiettivo di ricavi, registrato il primo giorno del mese: usare mesi interi. Sinonimi: obiettivo, budget"
    sql: ${TABLE}.target ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: ricavi_su_target {
    type: number
    label: "Ricavi su target"
    description: "Ricavi divisi per target: 100% significa obiettivo raggiunto"
    sql: SAFE_DIVIDE(${ricavi}, ${target}) ;;
    value_format: "0.0%"
  }

  measure: mq_anno {
    hidden: yes
    type: sum
    label: "Mq per anno"
    description: "Superficie ponderata per i giorni di apertura"
    sql: ${TABLE}.mq_anno ;;
    value_format: "#,##0"
  }

  measure: affitto {
    type: sum
    label: "Affitto"
    description: "Affitto maturato nel periodo, in euro"
    sql: ${TABLE}.affitto ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: affitto_su_ricavi {
    type: number
    label: "Affitto su ricavi"
    description: "Affitto diviso ricavi"
    sql: SAFE_DIVIDE(${affitto}, ${ricavi}) ;;
    value_format: "0.0%"
  }

  measure: vendite_mq {
    type: number
    label: "Vendite al mq (annue)"
    description: "Ricavi per metro quadro riportati a un anno. Con un periodo più breve di 12 mesi risente della stagionalità. Non usare insieme alla categoria. Sinonimi: resa al metro quadro, produttività"
    sql: SAFE_DIVIDE(${ricavi}, ${mq_anno}) ;;
    value_format: "\"€ \"#,##0"
  }

  measure: ricavi_ultimi_12m {
    type: sum
    label: "Ricavi ultimi 12 mesi"
    description: "Ricavi da dicembre 2025 a novembre 2026"
    sql: IF(${TABLE}.data >= '2025-12-01', ${TABLE}.ricavi, NULL) ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: ricavi_12m_precedenti {
    type: sum
    label: "Ricavi 12 mesi precedenti"
    description: "Ricavi da dicembre 2024 a novembre 2025"
    sql: IF(${TABLE}.data < '2025-12-01', ${TABLE}.ricavi, NULL) ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: crescita_ricavi {
    type: number
    label: "Crescita ricavi"
    description: "Variazione dei ricavi tra gli ultimi 12 mesi e i 12 precedenti. Non filtrare per data. Sinonimi: andamento, variazione annua"
    sql: SAFE_DIVIDE(${ricavi_ultimi_12m}, ${ricavi_12m_precedenti}) - 1 ;;
    value_format: "0.0%"
  }
}
