# Una riga per negozio. Vendite sintetiche, contesto da Overture Maps
view: negozi {
  label: "Negozio"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.mart_negozi` ;;

  dimension: id_negozio {
    primary_key: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: nome {
    type: string
    label: "Negozio"
    description: "Nome del negozio. Sinonimi: punto vendita, store, filiale"
    sql: ${TABLE}.nome ;;
    link: {
      label: "Apri la scheda del negozio"
      url: "/dashboards/voltaria_demo::d03_scheda_negozio?Negozio={{ value | url_encode }}"
    }
  }

  dimension: citta {
    type: string
    label: "Città"
    description: "Città del negozio"
    sql: ${TABLE}.citta ;;
  }

  dimension: provincia {
    type: string
    label: "Provincia"
    description: "Sigla della provincia"
    sql: ${TABLE}.provincia ;;
  }

  dimension: regione {
    type: string
    label: "Regione"
    description: "Regione italiana"
    sql: ${TABLE}.regione ;;
  }

  dimension: area {
    type: string
    label: "Area"
    description: "Nord, Centro, Sud e Isole"
    sql: ${TABLE}.area ;;
  }

  dimension: formato {
    type: string
    label: "Formato"
    description: "Tipo di negozio: centro città, centro commerciale, parco commerciale. Sinonimi: tipologia"
    sql: ${TABLE}.formato ;;
  }

  dimension: posizione_mappa {
    type: location
    label: "Posizione"
    description: "Posizione del negozio sulla mappa"
    sql_latitude: ${TABLE}.lat ;;
    sql_longitude: ${TABLE}.lon ;;
  }

  dimension: mq {
    type: number
    label: "Superficie (mq)"
    description: "Metri quadri di vendita"
    sql: ${TABLE}.mq ;;
    value_format: "#,##0"
  }

  dimension: data_apertura {
    type: date
    label: "Data apertura"
    description: "Data di apertura del negozio"
    sql: ${TABLE}.data_apertura ;;
    datatype: date
    convert_tz: no
  }

  dimension: parcheggio {
    type: yesno
    label: "Parcheggio"
    description: "Il negozio ha un parcheggio"
    sql: ${TABLE}.parcheggio ;;
  }

  dimension: comparabile {
    type: yesno
    label: "Negozio comparabile"
    description: "Aperto per tutti i 24 mesi"
    sql: ${TABLE}.comparabile ;;
  }

  dimension: gruppo {
    type: string
    label: "Gruppo di contesto"
    description: "Famiglia di negozi con un contesto simile, trovata con il clustering. Sinonimi: cluster, tipo di zona"
    sql: ${TABLE}.gruppo ;;
  }

  dimension: indicazione {
    type: string
    label: "Indicazione"
    description: "Suggerimento basato su vendite reali contro attese e forza della zona. Sinonimi: cosa fare, azione"
    sql: ${TABLE}.indicazione ;;
  }

  dimension: concorrenti_1km {
    type: number
    label: "Concorrenti entro 1 km (Overture)"
    description: "Negozi di elettronica entro 1 km, da Overture Maps"
    sql: ${TABLE}.concorrenti_1km ;;
    value_format: "#,##0"
  }

  dimension: complementari_1km {
    type: number
    label: "Complementari entro 1 km (Overture)"
    description: "Negozi che attirano clienti simili (moda, sport, giochi) entro 1 km, da Overture Maps"
    sql: ${TABLE}.complementari_1km ;;
    value_format: "#,##0"
  }

  dimension: fascia_concorrenza {
    type: string
    label: "Fascia di concorrenza"
    description: "Pochi, medi o molti concorrenti entro 1 km rispetto ai negozi dello stesso formato. Sinonimi: livello di concorrenza"
    sql: CASE WHEN ${TABLE}.concorrenti_1km < CASE ${TABLE}.formato WHEN 'centro città' THEN 22 WHEN 'centro commerciale' THEN 5 ELSE 4 END THEN '1. Pochi' WHEN ${TABLE}.concorrenti_1km < CASE ${TABLE}.formato WHEN 'centro città' THEN 35 WHEN 'centro commerciale' THEN 11 ELSE 9 END THEN '2. Medi' ELSE '3. Molti' END ;;
  }

  dimension: negozio_catena_vicino {
    type: string
    label: "Negozio Voltaria più vicino"
    description: "Il negozio della stessa catena più vicino"
    sql: ${TABLE}.negozio_catena_vicino ;;
  }

  dimension: km_negozio_catena {
    type: number
    label: "Km dal negozio Voltaria più vicino"
    description: "Distanza in linea d'aria. Sotto 1,5 km c'è rischio di sovrapposizione"
    sql: ${TABLE}.km_negozio_catena ;;
    value_format: "#,##0.0"
  }

  dimension: sovrapposto {
    type: yesno
    label: "Rischio sovrapposizione"
    description: "Un altro negozio della catena è a meno di 1,5 km"
    sql: ${TABLE}.km_negozio_catena < 1.5 ;;
  }

  dimension: negozio_nuovo {
    type: yesno
    label: "Negozio nuovo"
    description: "Aperto da meno di 12 mesi: ancora in avviamento"
    sql: ${TABLE}.negozio_nuovo ;;
  }

  dimension: sotto_attese {
    type: yesno
    label: "Sotto le attese"
    description: "Vendite al mq di almeno il 10% sotto quelle attese dalla zona"
    sql: ${TABLE}.scostamento_pct <= -0.10 AND NOT ${TABLE}.negozio_nuovo ;;
  }

  dimension: sopra_attese {
    type: yesno
    label: "Sopra le attese"
    description: "Vendite al mq di almeno il 10% sopra quelle attese dalla zona"
    sql: ${TABLE}.scostamento_pct >= 0.10 ;;
  }

  measure: numero_negozi {
    type: count
    label: "Numero negozi"
    description: "Quanti negozi"
    value_format: "#,##0"
  }

  measure: ricavi_12m {
    type: sum
    label: "Ricavi 12 mesi"
    description: "Ricavi degli ultimi 12 mesi. Sinonimi: vendite, fatturato"
    sql: ${TABLE}.ricavi_12m ;;
    value_format: "[>=1000000]\"€ \"0.0,,\"M\";[>=1000]\"€ \"0,\"k\";\"€ \"0"
  }

  measure: mq_totali {
    type: sum
    label: "Mq totali"
    description: "Somma dei metri quadri"
    sql: ${TABLE}.mq ;;
    value_format: "#,##0"
  }

  measure: vendite_mq_reali {
    type: average
    label: "Vendite al mq reali"
    description: "Vendite al metro quadro degli ultimi 12 mesi, riportate a un anno per i negozi nuovi. Media semplice tra negozi"
    sql: ${TABLE}.vendite_mq_reali ;;
    value_format: "\"€ \"#,##0"
  }

  measure: vendite_mq_attese {
    type: average
    label: "Vendite al mq attese"
    description: "Vendite al metro quadro previste dal modello in base a zona, formato e superficie. Media semplice tra negozi"
    sql: ${TABLE}.vendite_mq_attese ;;
    value_format: "\"€ \"#,##0"
  }

  measure: scostamento_pct {
    type: average
    label: "Scostamento dalle attese"
    description: "Vendite reali rispetto alle attese: negativo significa che il negozio vende meno di quanto la zona permette. Sinonimi: differenza, gap"
    sql: ${TABLE}.scostamento_pct ;;
    value_format: "+0.0%;-0.0%;0.0%"
  }

  measure: forza_zona {
    type: average
    label: "Forza della zona"
    description: "Vendite attese rispetto alla media del formato: positivo = zona migliore della media"
    sql: ${TABLE}.forza_zona_pct ;;
    value_format: "+0.0%;-0.0%;0.0%"
  }

  measure: concorrenti_medi {
    type: average
    label: "Concorrenti medi entro 1 km (Overture)"
    description: "Media dei negozi di elettronica entro 1 km"
    sql: ${TABLE}.concorrenti_1km ;;
    value_format: "#,##0.0"
  }

  measure: complementari_medi {
    type: average
    label: "Complementari medi entro 1 km (Overture)"
    description: "Media dei negozi complementari entro 1 km"
    sql: ${TABLE}.complementari_1km ;;
    value_format: "#,##0.0"
  }

  measure: distanza_minima {
    type: min
    label: "Km dal negozio Voltaria più vicino (minimo)"
    description: "Distanza minima da un altro negozio della catena"
    sql: ${TABLE}.km_negozio_catena ;;
    value_format: "#,##0.00"
  }
}
