view: zone_online {
  label: "Zona di consegna"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.dim_zone_online` ;;

  dimension: cap {
    primary_key: yes
    type: string
    label: "CAP"
    description: "CAP di consegna"
    sql: ${TABLE}.cap ;;
  }

  dimension: provincia {
    type: string
    label: "Provincia del negozio più vicino"
    description: "Provincia del negozio Voltaria più vicino al CAP"
    sql: ${TABLE}.provincia_negozio ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio vicino"
    description: "Negozio più vicino"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: km {
    type: number
    label: "Km dal negozio più vicino"
    description: "Distanza dal negozio più vicino"
    sql: ${TABLE}.km ;;
    value_format: "#,##0.0"
  }

  dimension: fascia_distanza {
    type: string
    label: "Distanza dal negozio"
    description: "Fascia di distanza dal negozio più vicino"
    sql: CASE WHEN ${TABLE}.km < 5 THEN '1. Meno di 5 km' WHEN ${TABLE}.km < 15 THEN '2. Da 5 a 15 km' WHEN ${TABLE}.km < 30 THEN '3. Da 15 a 30 km' ELSE '4. Oltre 30 km' END ;;
  }

  dimension: luoghi_overture {
    hidden: yes
    type: number
    label: "Luoghi nella zona"
    description: "Numero di luoghi Overture nel CAP"
    sql: ${TABLE}.luoghi_overture ;;
  }
}
