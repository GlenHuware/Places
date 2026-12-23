# Places Insights dal vivo, 36 mesi. Circa 15 GB per ogni riquadro: tenere la cache a 24 ore
view: places_evoluzione {
  label: "Evoluzione della zona"
  # NON aggiungere persistenza (PDT): i dati Places non si possono salvare
  derived_table: {
    sql:
WITH zona AS (
      SELECT WITH AGGREGATION_THRESHOLD
        n.id_negozio,
        h.snapshot_date,
        COUNTIF(h.business_status = 'OPERATIONAL') AS luoghi,
        COUNTIF(h.business_status = 'CLOSED_PERMANENTLY') AS chiusi,
        COUNTIF(h.business_status = 'OPERATIONAL' AND 'electronics_store' IN UNNEST(h.types)) AS concorrenti
      FROM `hw-test-placeinsight.places_insights___it.places_historical` h
      JOIN `hw-bi-glen-sandbox.demo_retail.dim_negozi` n ON ST_DWITHIN(h.point, n.posizione, 1000)
      GROUP BY n.id_negozio, h.snapshot_date
    ),
    italia AS (
      SELECT WITH AGGREGATION_THRESHOLD snapshot_date, COUNTIF(business_status = 'OPERATIONAL') AS luoghi
      FROM `hw-test-placeinsight.places_insights___it.places_historical`
      GROUP BY snapshot_date
    )
    SELECT
      z.id_negozio, z.snapshot_date, z.luoghi, z.chiusi, z.concorrenti,
      SAFE_DIVIDE(100 * z.luoghi, FIRST_VALUE(z.luoghi) OVER w) AS indice_zona,
      SAFE_DIVIDE(100 * i.luoghi, FIRST_VALUE(i.luoghi) OVER w) AS indice_italia
    FROM zona z JOIN italia i USING (snapshot_date)
    WINDOW w AS (PARTITION BY z.id_negozio ORDER BY z.snapshot_date) ;;
  }

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',CAST(${TABLE}.snapshot_date AS STRING)) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension_group: rilevazione {
    type: time
    label: "Rilevazione"
    description: "Mese della fotografia dei dati Places, da gennaio 2024 a dicembre 2026"
    timeframes: [raw, month, year]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.snapshot_date ;;
  }

  measure: luoghi_zona {
    type: average
    label: "Luoghi attivi in zona"
    description: "Luoghi operativi entro 1 km, media per negozio. Parte della crescita dipende dalla copertura del dato"
    sql: ${TABLE}.luoghi ;;
    value_format: "#,##0.0"
  }

  measure: concorrenti_zona {
    type: average
    label: "Concorrenti in zona"
    description: "Negozi di elettronica operativi entro 1 km, media per negozio"
    sql: ${TABLE}.concorrenti ;;
    value_format: "#,##0.0"
  }

  measure: indice_zona {
    type: average
    label: "Indice zona"
    description: "Luoghi attivi in zona, gennaio 2024 = 100"
    sql: ${TABLE}.indice_zona ;;
    value_format: "#,##0.0"
  }

  measure: indice_italia {
    type: average
    label: "Indice Italia"
    description: "Luoghi attivi in Italia, gennaio 2024 = 100"
    sql: ${TABLE}.indice_italia ;;
    value_format: "#,##0.0"
  }

  measure: indice_relativo {
    type: average
    label: "Indice rispetto all'Italia"
    description: "Sopra 100 la zona cresce più della media nazionale, sotto 100 meno. Sinonimi: crescita del quartiere"
    sql: ${TABLE}.indice_zona / ${TABLE}.indice_italia * 100 ;;
    value_format: "#,##0.0"
  }

  measure: indice_relativo_finale {
    type: average
    label: "Indice rispetto all'Italia a dicembre 2026"
    description: "Ultimo valore disponibile, gennaio 2024 = 100"
    sql: IF(${TABLE}.snapshot_date = '2026-12-01', ${TABLE}.indice_zona / ${TABLE}.indice_italia * 100, NULL) ;;
    value_format: "#,##0.0"
  }

  measure: somma_chiusi {
    hidden: yes
    type: sum
    label: "Chiusi"
    description: "Somma tecnica"
    sql: ${TABLE}.chiusi ;;
    value_format: "#,##0"
  }

  measure: somma_attivi {
    hidden: yes
    type: sum
    label: "Attivi"
    description: "Somma tecnica"
    sql: ${TABLE}.luoghi ;;
    value_format: "#,##0"
  }

  measure: quota_chiusi {
    type: number
    label: "Quota di luoghi chiusi definitivamente"
    description: "Luoghi segnati come chiusi per sempre sul totale di quelli attivi e chiusi. È un valore accumulato nel tempo"
    sql: SAFE_DIVIDE(${somma_chiusi}, ${somma_chiusi} + ${somma_attivi}) ;;
    value_format: "0.0%"
  }
}
